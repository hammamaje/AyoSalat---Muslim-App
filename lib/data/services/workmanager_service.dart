import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:workmanager/workmanager.dart';

import '../models/location_point.dart';
import '../models/user_settings.dart';
import 'home_widget_service.dart';
import 'notification_service.dart';
import 'prayer_calculation_service.dart';

const _taskName = 'com.hammamaja.ayosalat.schedulePrayers';
const _uniqueName = 'prayerNotificationScheduler';

/// Top-level callback for WorkManager.
///
/// Runs in a **separate isolate** – no Riverpod / widget tree access.
/// Reads location & settings from [SharedPreferences], calculates prayer
/// times, and re-schedules local notifications.
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    tz.initializeTimeZones();

    // Best-effort timezone – fallback to Jakarta for Indonesia.
    try {
      tz.setLocalLocation(tz.getLocation('Asia/Jakarta'));
    } catch (_) {}

    try {
      final prefs = await SharedPreferences.getInstance();

      // --- Read persisted location ---
      final lat = prefs.getDouble('saved_latitude') ?? -6.2088;
      final lng = prefs.getDouble('saved_longitude') ?? 106.8456;
      final city = prefs.getString('saved_city') ?? 'Jakarta';
      final method = prefs.getString('calculation_method') ?? 'MWL';
      final madhab = prefs.getString('madhab') ?? 'Shafi';

      final location =
          LocationPoint(latitude: lat, longitude: lng, city: city);

      final calcService = PrayerCalculationService();

      final rollingPrayerTimes = List.generate(7, (index) {
        final date = DateTime.now().add(Duration(days: index));
        return calcService.calculatePrayerTimes(
          location: location,
          date: date,
          calculationMethod: method,
          madhab: madhab,
        );
      });

      // --- Read notification toggles ---
      final notifEnabled = <String, bool>{
        'fajr': prefs.getBool('notif_fajr') ?? true,
        'dhuhr': prefs.getBool('notif_dhuhr') ?? true,
        'asr': prefs.getBool('notif_asr') ?? true,
        'maghrib': prefs.getBool('notif_maghrib') ?? true,
        'isha': prefs.getBool('notif_isha') ?? true,
      };

      final settings = UserSettings(
        calculationMethod: method,
        madhab: madhab,
        city: city,
        latitude: lat,
        longitude: lng,
        isDarkMode: false,
        isRamadanMode: prefs.getBool('is_ramadan_mode') ?? true,
        notifEnabled: notifEnabled,
        adhanSound: 'default',
        language: prefs.getString('language') ?? 'id',
      );

      final notifService = NotificationService();
      await notifService.initialize();
      await notifService.scheduleMultiDayPrayerNotifications(
        rollingPrayerTimes,
        settings,
      );

      // Refresh home-screen widget from background so next prayer changes
      // automatically even when the app is not opened.
      await HomeWidgetService.updateWidget(
        prayerTime: rollingPrayerTimes.first,
        city: city,
      );

      debugPrint('[AyoSalat-WM] Notifications re-scheduled via WorkManager');
    } catch (e, st) {
      debugPrint('[AyoSalat-WM] WorkManager task failed: $e\n$st');
    }

    return true;
  });
}

/// Register the periodic WorkManager task.
///
/// Call once in [main] after Flutter is initialised.
Future<void> initializeWorkManager() async {
  await Workmanager().initialize(callbackDispatcher);
  await Workmanager().registerPeriodicTask(
    _uniqueName,
    _taskName,
    frequency: const Duration(minutes: 15),
    constraints: Constraints(networkType: NetworkType.notRequired),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
    backoffPolicy: BackoffPolicy.linear,
    backoffPolicyDelay: const Duration(minutes: 15),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Settings persistence helpers (used by both WorkManager callback and UI)
// ─────────────────────────────────────────────────────────────────────────────

class SettingsPersistence {
  /// Persist current location for WorkManager background scheduling.
  static Future<void> saveLocation(LocationPoint location) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('saved_latitude', location.latitude);
    await prefs.setDouble('saved_longitude', location.longitude);
    await prefs.setString('saved_city', location.city);
  }

  /// Persist all user settings so they survive app restart & WorkManager reads.
  static Future<void> saveSettings(UserSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('calculation_method', settings.calculationMethod);
    await prefs.setString('madhab', settings.madhab);
    await prefs.setBool('is_ramadan_mode', settings.isRamadanMode);
    await prefs.setString('language', settings.language);
    for (final entry in settings.notifEnabled.entries) {
      await prefs.setBool('notif_${entry.key}', entry.value);
    }
  }

  /// Load settings saved by [saveSettings] – used in WorkManager callback &
  /// to restore state on cold start.
  static Future<UserSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return UserSettings(
      calculationMethod: prefs.getString('calculation_method') ?? 'MWL',
      madhab: prefs.getString('madhab') ?? 'Shafi',
      city: prefs.getString('saved_city') ?? 'Jakarta',
      latitude: prefs.getDouble('saved_latitude') ?? -6.2088,
      longitude: prefs.getDouble('saved_longitude') ?? 106.8456,
      isDarkMode: prefs.getBool('is_dark_mode') ?? false,
      isRamadanMode: prefs.getBool('is_ramadan_mode') ?? true,
      notifEnabled: {
        'fajr': prefs.getBool('notif_fajr') ?? true,
        'dhuhr': prefs.getBool('notif_dhuhr') ?? true,
        'asr': prefs.getBool('notif_asr') ?? true,
        'maghrib': prefs.getBool('notif_maghrib') ?? true,
        'isha': prefs.getBool('notif_isha') ?? true,
      },
      adhanSound: prefs.getString('adhan_sound') ?? 'default',
      language: prefs.getString('language') ?? 'id',
    );
  }
}
