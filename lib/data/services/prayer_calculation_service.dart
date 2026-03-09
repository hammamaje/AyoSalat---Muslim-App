import 'package:adhan/adhan.dart' as adhan;
import '../models/location_point.dart';
import '../models/prayer_time.dart';

class PrayerCalculationService {
  PrayerTime calculatePrayerTimes({
    required LocationPoint location,
    required DateTime date,
    required String calculationMethod,
    required String madhab,
  }) {
    final coordinates = adhan.Coordinates(location.latitude, location.longitude);
    final params = _getCalculationParameters(calculationMethod, madhab);
    final prayerTimes = adhan.PrayerTimes(
      coordinates,
      _convertToDateComponents(date),
      params,
    );

    return PrayerTime(
      fajr: prayerTimes.fajr,
      dhuhr: prayerTimes.dhuhr,
      asr: prayerTimes.asr,
      maghrib: prayerTimes.maghrib,
      isha: prayerTimes.isha,
      imsak: prayerTimes.fajr.subtract(const Duration(minutes: 10)),
      sunrise: prayerTimes.sunrise,
      location: location.city,
      date: date,
    );
  }

  adhan.CalculationParameters _getCalculationParameters(
    String method,
    String madhab,
  ) {
    adhan.CalculationParameters params;

    switch (method.toUpperCase()) {
      case 'MWL':
        params = adhan.CalculationMethod.muslim_world_league.getParameters();
        break;
      case 'ISNA':
        params = adhan.CalculationMethod.north_america.getParameters();
        break;
      case 'EGYPT':
        params = adhan.CalculationMethod.egyptian.getParameters();
        break;
      case 'MAKKAH':
        params = adhan.CalculationMethod.umm_al_qura.getParameters();
        break;
      case 'KARACHI':
        params = adhan.CalculationMethod.karachi.getParameters();
        break;
      case 'DUBAI':
        params = adhan.CalculationMethod.dubai.getParameters();
        break;
      case 'QATAR':
        params = adhan.CalculationMethod.qatar.getParameters();
        break;
      case 'KUWAIT':
        params = adhan.CalculationMethod.kuwait.getParameters();
        break;
      case 'SINGAPORE':
        params = adhan.CalculationMethod.singapore.getParameters();
        break;
      default:
        params = adhan.CalculationMethod.muslim_world_league.getParameters();
    }

    // Set madhab for Asr calculation
    if (madhab.toLowerCase() == 'hanafi') {
      params.madhab = adhan.Madhab.hanafi;
    } else {
      params.madhab = adhan.Madhab.shafi;
    }

    return params;
  }

  adhan.DateComponents _convertToDateComponents(DateTime date) {
    return adhan.DateComponents(date.year, date.month, date.day);
  }

  List<PrayerTime> calculateMonthlyPrayerTimes({
    required LocationPoint location,
    required DateTime month,
    required String calculationMethod,
    required String madhab,
  }) {
    final lastDay = DateTime(month.year, month.month + 1, 0);
    final days = lastDay.day;

    return List.generate(days, (index) {
      final date = DateTime(month.year, month.month, index + 1);
      return calculatePrayerTimes(
        location: location,
        date: date,
        calculationMethod: calculationMethod,
        madhab: madhab,
      );
    });
  }
}
