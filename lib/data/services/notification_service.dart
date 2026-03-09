import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../core/extensions/datetime_extensions.dart';
import '../models/prayer_time.dart';
import '../models/user_settings.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static const String _prayerChannelId = 'prayer_times';
  static const String _testChannelId = 'test_channel';

  static bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    // Timezone is already initialized & local location set in main.dart.
    // No need to call initializeTimeZones() here again.

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Explicitly create channels on Android for better reliability.
    // Some OEM ROMs are more stable when channels are pre-created.
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _prayerChannelId,
        'Prayer Times',
        description: 'Notifications for prayer times',
        importance: Importance.max,
        playSound: true,
      ),
    );

    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _testChannelId,
        'Test Notifications',
        description: 'Test notification channel',
        importance: Importance.high,
      ),
    );

    _initialized = true;
  }

  static void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap
    // Can navigate to specific screen based on payload
  }

  Future<bool> requestPermissions() async {
    if (!_initialized) await initialize();

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    final androidPermission = await androidPlugin
        ?.requestNotificationsPermission();

    // Android 12+ exact alarm permission path (best-effort).
    // If API/implementation doesn't support it, this is simply ignored.
    try {
      await androidPlugin?.requestExactAlarmsPermission();
    } catch (_) {
      // No-op on unsupported API/plugin versions.
    }

    final iosPermission = await _notifications
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );

    return androidPermission ?? iosPermission ?? true;
  }

  Future<bool> _canShowNotifications() async {
    if (!_initialized) await initialize();

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin == null) return true;

    try {
      final granted = await androidPlugin.areNotificationsEnabled();
      return granted ?? true;
    } catch (_) {
      return true;
    }
  }

  /// Schedules prayer notifications for multiple days (today + tomorrow).
  ///
  /// This ensures that even if the user doesn't open the app the next day,
  /// they will still receive notifications for tomorrow's prayers.
  Future<void> scheduleMultiDayPrayerNotifications(
    List<PrayerTime> prayerTimesList,
    UserSettings settings,
  ) async {
    if (!_initialized) await initialize();

    // Always re-request permission (safe no-op if already granted).
    // Prevents silent failures when onboarding was skipped or permission revoked.
    await requestPermissions();

    final canNotify = await _canShowNotifications();
    if (!canNotify) {
      debugPrint('[AyoSalat] Notification permission denied. Skip scheduling.');
      return;
    }

    await cancelAllPrayerNotifications();

    for (int dayIndex = 0; dayIndex < prayerTimesList.length; dayIndex++) {
      await _scheduleDayNotifications(
        prayerTimesList[dayIndex],
        settings,
        dayIndex,
      );
    }

    final pending = await _notifications.pendingNotificationRequests();
    debugPrint('[AyoSalat] Pending scheduled notifications: ${pending.length}');
  }

  /// Backward-compatible single-day scheduling (delegates to multi-day).
  Future<void> schedulePrayerNotifications(
    PrayerTime prayerTime,
    UserSettings settings,
  ) async {
    await scheduleMultiDayPrayerNotifications([prayerTime], settings);
  }

  Future<void> _scheduleDayNotifications(
    PrayerTime prayerTime,
    UserSettings settings,
    int dayOffset,
  ) async {
    final now = DateTime.now();

    final prayers = {
      'fajr': prayerTime.fajr,
      'dhuhr': prayerTime.dhuhr,
      'asr': prayerTime.asr,
      'maghrib': prayerTime.maghrib,
      'isha': prayerTime.isha,
    };

    final prayerNames = {
      'fajr': 'Subuh',
      'dhuhr': 'Dzuhur',
      'asr': 'Ashar',
      'maghrib': 'Maghrib',
      'isha': 'Isya',
    };

    // Deterministic IDs: base 1000, each day offset by 100, each prayer by 10
    final baseId = 1000 + (dayOffset * 100);
    int prayerIndex = 0;

    for (final entry in prayers.entries) {
      final prayerKey = entry.key;
      final prayerDateTime = entry.value;
      final prayerName = prayerNames[prayerKey]!;

      // Check if notification is enabled for this prayer
      if (settings.notifEnabled[prayerKey] != true) {
        prayerIndex++;
        continue;
      }

      // Skip if prayer time has already passed
      if (prayerDateTime.isBefore(now)) {
        prayerIndex++;
        continue;
      }

      // Schedule main prayer notification (at exact prayer time)
      final mainId = baseId + prayerIndex * 10;
      debugPrint(
        '[AyoSalat] Scheduling $prayerName (day+$dayOffset) '
        'id=$mainId at $prayerDateTime',
      );
      await _scheduleNotification(
        id: mainId,
        title: 'Waktu $prayerName telah tiba',
        body: 'Allahu Akbar - Saatnya menunaikan sholat $prayerName',
        scheduledTime: prayerDateTime,
        payload: prayerKey,
      );

      // Schedule reminder 15 minutes before (if time allows)
      final reminderTime =
          prayerDateTime.subtract(const Duration(minutes: 15));
      if (reminderTime.isAfter(now)) {
        await _scheduleNotification(
          id: mainId + 1,
          title: 'Pengingat Sholat',
          body: 'Sholat $prayerName dalam 15 menit lagi',
          scheduledTime: reminderTime,
          payload: '${prayerKey}_reminder',
        );
      }

      prayerIndex++;
    }

    // Ramadan-specific notifications
    if (prayerTime.date.isRamadan) {
      await _scheduleRamadanNotificationsForDay(prayerTime, dayOffset);
    }
  }

  Future<void> _scheduleRamadanNotificationsForDay(
    PrayerTime prayerTime,
    int dayOffset,
  ) async {
    final now = DateTime.now();
    final baseId = 5000 + (dayOffset * 10);

    final imsakReminder =
        prayerTime.imsak.subtract(const Duration(minutes: 30));
    if (imsakReminder.isAfter(now)) {
      await _scheduleNotification(
        id: baseId,
        title: 'Ramadan: Imsak 30 Menit Lagi',
        body: 'Persiapkan sahur Anda. Waktu imsak akan segera tiba.',
        scheduledTime: imsakReminder,
        payload: 'ramadan_imsak_reminder',
      );
    }

    final iftarReminder =
        prayerTime.maghrib.subtract(const Duration(minutes: 10));
    if (iftarReminder.isAfter(now)) {
      await _scheduleNotification(
        id: baseId + 1,
        title: 'Ramadan: Waktu Berbuka 10 Menit Lagi',
        body: 'Siapkan buka puasa, Maghrib akan tiba sebentar lagi.',
        scheduledTime: iftarReminder,
        payload: 'ramadan_iftar_reminder',
      );
    }
  }

  Future<void> _scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      _prayerChannelId,
      'Prayer Times',
      channelDescription: 'Notifications for prayer times',
      importance: Importance.max,
      priority: Priority.max,
      enableVibration: true,
      playSound: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final tzScheduledTime = tz.TZDateTime.from(scheduledTime, tz.local);

    // Try strictest/most reliable mode first, then gracefully fallback.
    Future<void> scheduleWithMode(AndroidScheduleMode mode) {
      return _notifications.zonedSchedule(
        id,
        title,
        body,
        tzScheduledTime,
        details,
        androidScheduleMode: mode,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: payload,
      );
    }

    try {
      await scheduleWithMode(AndroidScheduleMode.alarmClock);
    } catch (e1) {
      debugPrint('[AyoSalat] alarmClock failed for id=$id: $e1');
      try {
        await scheduleWithMode(AndroidScheduleMode.exactAllowWhileIdle);
      } catch (e2) {
        debugPrint('[AyoSalat] exactAllowWhileIdle failed for id=$id: $e2');
        await scheduleWithMode(AndroidScheduleMode.inexactAllowWhileIdle);
      }
    }
  }

  Future<void> cancelAllPrayerNotifications() async {
    try {
      await _notifications.cancelAll();
    } on PlatformException catch (e) {
      // Known flutter_local_notifications issue: old scheduled notifications
      // stored in SharedPreferences may be missing the "type" parameter,
      // causing a RuntimeException when cancelAll() tries to deserialize them.
      // Fix: clear the stale stored data and retry.
      if (e.message?.contains('Missing type parameter') == true ||
          e.code == 'error') {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove('scheduled_notifications');
        // Retry after clearing corrupt data
        try {
          await _notifications.cancelAll();
        } catch (_) {
          // Ignore any second failure; stale data is now cleared
        }
      }
    }
  }

  Future<void> showTestNotification() async {
    if (!_initialized) await initialize();

    const androidDetails = AndroidNotificationDetails(
      _testChannelId,
      'Test Notifications',
      channelDescription: 'Test notification channel',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      0,
      'Test Notification',
      'Notifikasi berfungsi dengan baik!',
      details,
    );
  }

  Future<int> getPendingNotificationCount() async {
    if (!_initialized) await initialize();
    final pending = await _notifications.pendingNotificationRequests();
    return pending.length;
  }
}
