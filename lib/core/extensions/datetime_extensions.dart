import 'package:hijri/hijri_calendar.dart';

extension DateTimeExtensions on DateTime {
  String toHijriLabel() {
    final hijri = HijriCalendar.fromDate(this);
    return '${hijri.hDay} ${hijri.getLongMonthName()} ${hijri.hYear} H';
  }

  bool get isRamadan {
    final hijri = HijriCalendar.fromDate(this);
    return hijri.hMonth == 9;
  }
}
