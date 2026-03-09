class PrayerTime {
  const PrayerTime({
    required this.fajr,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.imsak,
    required this.sunrise,
    required this.location,
    required this.date,
  });

  final DateTime fajr;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;
  final DateTime imsak;
  final DateTime sunrise;
  final String location;
  final DateTime date;
}
