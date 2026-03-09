import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:ayosalat/core/providers/location_provider.dart';
import 'package:ayosalat/core/providers/schedule_provider.dart';
import 'package:ayosalat/data/models/location_point.dart';
import 'package:ayosalat/data/models/prayer_time.dart';
import 'package:ayosalat/data/models/user_settings.dart';
import 'package:ayosalat/features/schedule/presentation/schedule_screen.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
  });

  PrayerTime dummyPrayer(DateTime date) {
    return PrayerTime(
      date: date,
      location: 'Jakarta',
      imsak: DateTime(date.year, date.month, date.day, 4, 20),
      fajr: DateTime(date.year, date.month, date.day, 4, 30),
      sunrise: DateTime(date.year, date.month, date.day, 5, 45),
      dhuhr: DateTime(date.year, date.month, date.day, 11, 55),
      asr: DateTime(date.year, date.month, date.day, 15, 15),
      maghrib: DateTime(date.year, date.month, date.day, 17, 52),
      isha: DateTime(date.year, date.month, date.day, 19, 2),
    );
  }

  testWidgets('shows segmented tabs in schedule screen', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsProvider.overrideWith((ref) => UserSettings.initial()),
          currentLocationProvider.overrideWith(
            (ref) async => const LocationPoint(
              latitude: -6.2088,
              longitude: 106.8456,
              city: 'Jakarta',
            ),
          ),
          scheduleQueryProvider.overrideWith(
            (ref) => ScheduleQuery(
              range: ScheduleRange.daily,
              focusDate: DateTime(2026, 3, 6),
            ),
          ),
          schedulePrayerTimesProvider.overrideWith(
            (ref, query) async => [dummyPrayer(DateTime(2026, 3, 6))],
          ),
        ],
        child: const MaterialApp(home: ScheduleScreen()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Harian'), findsOneWidget);
    expect(find.text('Mingguan'), findsOneWidget);
    expect(find.text('Bulanan'), findsOneWidget);
    expect(find.text('Ramadan'), findsOneWidget);
  });

  testWidgets('shows ramadan table headers on ramadan range', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsProvider.overrideWith((ref) => UserSettings.initial()),
          currentLocationProvider.overrideWith(
            (ref) async => const LocationPoint(
              latitude: -6.2088,
              longitude: 106.8456,
              city: 'Jakarta',
            ),
          ),
          scheduleQueryProvider.overrideWith(
            (ref) => ScheduleQuery(
              range: ScheduleRange.ramadan,
              focusDate: DateTime(2026, 3, 6),
            ),
          ),
          schedulePrayerTimesProvider.overrideWith(
            (ref, query) async => [dummyPrayer(DateTime(2026, 3, 6))],
          ),
        ],
        child: const MaterialApp(home: ScheduleScreen()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Hari'), findsOneWidget);
    expect(find.text('Imsak'), findsOneWidget);
    expect(find.text('Buka'), findsOneWidget);
  });
}
