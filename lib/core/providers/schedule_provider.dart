import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijri/hijri_calendar.dart';

import '../../data/models/prayer_time.dart';
import 'location_provider.dart';
import 'prayer_provider.dart';

enum ScheduleRange { daily, weekly, monthly, ramadan }

class ScheduleQuery {
  const ScheduleQuery({
    required this.range,
    required this.focusDate,
  });

  final ScheduleRange range;
  final DateTime focusDate;

  ScheduleQuery copyWith({
    ScheduleRange? range,
    DateTime? focusDate,
  }) {
    return ScheduleQuery(
      range: range ?? this.range,
      focusDate: focusDate ?? this.focusDate,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScheduleQuery &&
        other.range == range &&
        other.focusDate.year == focusDate.year &&
        other.focusDate.month == focusDate.month &&
        other.focusDate.day == focusDate.day;
  }

  @override
  int get hashCode => Object.hash(range, focusDate.year, focusDate.month, focusDate.day);
}

final scheduleQueryProvider = StateProvider<ScheduleQuery>(
  (ref) => ScheduleQuery(
    range: ScheduleRange.daily,
    focusDate: DateTime.now(),
  ),
);

final hijriEventsProvider = Provider<Map<String, String>>((ref) {
  return const {
    '1-1': '1 Muharram (Tahun Baru Hijriah)',
    '1-10': 'Asyura',
    '3-12': 'Maulid Nabi',
    '7-27': 'Isra Mi\'raj',
    '8-15': 'Nisfu Sya\'ban',
    '9-1': 'Awal Ramadan',
    '9-17': 'Nuzulul Qur\'an',
    '10-1': 'Idul Fitri',
    '12-9': 'Wukuf Arafah',
    '12-10': 'Idul Adha',
  };
});

final schedulePrayerTimesProvider =
    FutureProvider.family<List<PrayerTime>, ScheduleQuery>((ref, query) async {
  final location = await ref.watch(currentLocationProvider.future);
  final settings = ref.watch(settingsProvider);
  final service = ref.watch(prayerCalculationServiceProvider);

  switch (query.range) {
    case ScheduleRange.daily:
      final prayer = service.calculatePrayerTimes(
        location: location,
        date: query.focusDate,
        calculationMethod: settings.calculationMethod,
        madhab: settings.madhab,
      );
      return [prayer];
    case ScheduleRange.weekly:
      final startOfWeek = query.focusDate.subtract(
        Duration(days: query.focusDate.weekday - 1),
      );
      return List.generate(7, (index) {
        final date = startOfWeek.add(Duration(days: index));
        return service.calculatePrayerTimes(
          location: location,
          date: date,
          calculationMethod: settings.calculationMethod,
          madhab: settings.madhab,
        );
      });
    case ScheduleRange.monthly:
      return service.calculateMonthlyPrayerTimes(
        location: location,
        month: DateTime(query.focusDate.year, query.focusDate.month),
        calculationMethod: settings.calculationMethod,
        madhab: settings.madhab,
      );
    case ScheduleRange.ramadan:
      final ramadanStart = _findRamadanStart(query.focusDate.year);
      return List.generate(30, (index) {
        final date = ramadanStart.add(Duration(days: index));
        return service.calculatePrayerTimes(
          location: location,
          date: date,
          calculationMethod: settings.calculationMethod,
          madhab: settings.madhab,
        );
      });
  }
});

DateTime _findRamadanStart(int year) {
  final start = DateTime(year, 1, 1);
  for (var i = 0; i < 370; i++) {
    final date = start.add(Duration(days: i));
    final hijri = HijriCalendar.fromDate(date);
    if (hijri.hMonth == 9 && hijri.hDay == 1) {
      return date;
    }
  }

  // Fallback if scan fails.
  return DateTime(year, 3, 1);
}
