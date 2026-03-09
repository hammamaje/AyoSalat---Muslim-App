import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';

import '../models/prayer_time.dart';

/// Updates the native Android / iOS home-screen widget with prayer data.
class HomeWidgetService {
  static const _androidWidgetName = 'PrayerWidgetProvider';

  /// Push latest prayer data to the home-screen widget.
  static Future<void> updateWidget({
    required PrayerTime prayerTime,
    required String city,
  }) async {
    try {
      final now = DateTime.now();
      final timeFormat = DateFormat('HH:mm');

      // Find the next upcoming prayer.
      final prayers = [
        ('Subuh', prayerTime.fajr),
        ('Dzuhur', prayerTime.dhuhr),
        ('Ashar', prayerTime.asr),
        ('Maghrib', prayerTime.maghrib),
        ('Isya', prayerTime.isha),
      ];

      String nextName = 'Subuh';
      DateTime nextTime = prayerTime.fajr.add(const Duration(days: 1));

      for (final (name, time) in prayers) {
        if (time.isAfter(now)) {
          nextName = name;
          nextTime = time;
          break;
        }
      }

      final remaining = nextTime.difference(now);
      final hours = remaining.inHours;
      final minutes = remaining.inMinutes % 60;
      final countdownText =
          hours > 0 ? '${hours}j ${minutes}m lagi' : '${minutes}m lagi';

      // Save all fields that the native widget layout reads.
      await HomeWidget.saveWidgetData<String>(
          'next_prayer_name', nextName);
      await HomeWidget.saveWidgetData<String>(
          'next_prayer_time', timeFormat.format(nextTime));
      await HomeWidget.saveWidgetData<String>('countdown', countdownText);
      await HomeWidget.saveWidgetData<String>('city', city);
      await HomeWidget.saveWidgetData<String>(
          'date', DateFormat('d MMM yyyy').format(now));

      // All five prayer times for the full-size widget variant.
      await HomeWidget.saveWidgetData<String>(
          'fajr_time', timeFormat.format(prayerTime.fajr));
      await HomeWidget.saveWidgetData<String>(
          'dhuhr_time', timeFormat.format(prayerTime.dhuhr));
      await HomeWidget.saveWidgetData<String>(
          'asr_time', timeFormat.format(prayerTime.asr));
      await HomeWidget.saveWidgetData<String>(
          'maghrib_time', timeFormat.format(prayerTime.maghrib));
      await HomeWidget.saveWidgetData<String>(
          'isha_time', timeFormat.format(prayerTime.isha));

      await HomeWidget.updateWidget(androidName: _androidWidgetName);

      debugPrint(
        '[AyoSalat] Home widget updated: $nextName '
        '${timeFormat.format(nextTime)}',
      );
    } catch (e) {
      debugPrint('[AyoSalat] Home widget update failed: $e');
    }
  }
}
