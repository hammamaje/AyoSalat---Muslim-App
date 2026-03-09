import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/prayer_time.dart';
import '../../data/services/home_widget_service.dart';
import '../../data/services/prayer_calculation_service.dart';
import 'location_provider.dart';
import 'notification_provider.dart';

final prayerCalculationServiceProvider = Provider((ref) {
  return PrayerCalculationService();
});

/// Calculates today's prayer times based on current location and settings.
/// Intentionally does NOT schedule notifications — keep this fast for the UI.
final todayPrayerTimesProvider = FutureProvider<PrayerTime>((ref) async {
  final location = await ref.watch(currentLocationProvider.future);
  final settings = ref.watch(settingsProvider);
  final service = ref.watch(prayerCalculationServiceProvider);

  final prayerTime = service.calculatePrayerTimes(
    location: location,
    date: DateTime.now(),
    calculationMethod: settings.calculationMethod,
    madhab: settings.madhab,
  );

  // Update home-screen widget with the latest prayer data.
  HomeWidgetService.updateWidget(
    prayerTime: prayerTime,
    city: location.city,
  ).catchError((e) => debugPrint('[AyoSalat] Widget update: $e'));

  return prayerTime;
});

/// Schedules prayer notifications for several days ahead.
/// Runs AFTER [todayPrayerTimesProvider] so the UI is already rendered.
/// Kept separate to avoid 20+ sequential platform-channel calls blocking
/// the UI during the initial screen render.
final schedulePrayerNotificationsProvider = FutureProvider<void>((ref) async {
  // Wait for today's prayer times so we don't compete with UI rendering.
  await ref.watch(todayPrayerTimesProvider.future);
  final settings = ref.watch(settingsProvider);
  final service = ref.watch(prayerCalculationServiceProvider);
  final location = await ref.watch(currentLocationProvider.future);
  final notificationService = ref.read(notificationServiceProvider);

  // Keep a rolling window so notifications remain available even if the app
  // is not opened every day.
  final daysToSchedule = List.generate(7, (index) {
    final date = DateTime.now().add(Duration(days: index));
    return service.calculatePrayerTimes(
      location: location,
      date: date,
      calculationMethod: settings.calculationMethod,
      madhab: settings.madhab,
    );
  });

  try {
    await notificationService.scheduleMultiDayPrayerNotifications(
      daysToSchedule,
      settings,
    );
  } catch (e, st) {
    // Notification scheduling is best-effort; keep app responsive but log cause.
    debugPrint('[AyoSalat] Failed to schedule prayer notifications: $e');
    debugPrint('$st');
  }
});

final nextPrayerProvider = Provider<DateTime?>((ref) {
  final prayerTimesAsync = ref.watch(todayPrayerTimesProvider);

  return prayerTimesAsync.when(
    data: (prayerTimes) {
      final now = DateTime.now();
      final prayers = [
        prayerTimes.fajr,
        prayerTimes.dhuhr,
        prayerTimes.asr,
        prayerTimes.maghrib,
        prayerTimes.isha,
      ];

      for (final prayer in prayers) {
        if (prayer.isAfter(now)) {
          return prayer;
        }
      }

      // If all prayers passed, return tomorrow's Fajr (approximate)
      return prayerTimes.fajr.add(const Duration(days: 1));
    },
    loading: () => null,
    error: (err, _) => null,
  );
});

final nextPrayerNameProvider = Provider<String>((ref) {
  final prayerTimesAsync = ref.watch(todayPrayerTimesProvider);
  final nextPrayer = ref.watch(nextPrayerProvider);

  return prayerTimesAsync.when(
    data: (prayerTimes) {
      if (nextPrayer == null) return '';

      if (nextPrayer.isAtSameMomentAs(prayerTimes.fajr) ||
          nextPrayer.day != DateTime.now().day) {
        return 'Subuh';
      } else if (nextPrayer.isAtSameMomentAs(prayerTimes.dhuhr)) {
        return 'Dzuhur';
      } else if (nextPrayer.isAtSameMomentAs(prayerTimes.asr)) {
        return 'Ashar';
      } else if (nextPrayer.isAtSameMomentAs(prayerTimes.maghrib)) {
        return 'Maghrib';
      } else if (nextPrayer.isAtSameMomentAs(prayerTimes.isha)) {
        return 'Isya';
      }

      return '';
    },
    loading: () => '',
    error: (error, stackTrace) => '',
  );
});

enum PrayerStatus { passed, current, upcoming }

final prayerStatusProvider =
    Provider.family<PrayerStatus, DateTime>((ref, prayerTime) {
  final now = DateTime.now();
  final tolerance = const Duration(minutes: 30);

  if (now.isAfter(prayerTime.add(tolerance))) {
    return PrayerStatus.passed;
  } else if (now.isAfter(prayerTime.subtract(const Duration(minutes: 5))) &&
      now.isBefore(prayerTime.add(tolerance))) {
    return PrayerStatus.current;
  } else {
    return PrayerStatus.upcoming;
  }
});
