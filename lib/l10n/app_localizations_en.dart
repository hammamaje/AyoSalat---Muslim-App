// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'AyoSalat';

  @override
  String get home => 'Home';

  @override
  String get schedule => 'Schedule';

  @override
  String get qibla => 'Qibla';

  @override
  String get duaDzikir => 'Dua & Dhikr';

  @override
  String get settings => 'Settings';

  @override
  String get nextPrayer => 'Next Prayer';

  @override
  String get remaining => 'remaining';

  @override
  String get fajr => 'Fajr';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String get sunrise => 'Sunrise';

  @override
  String get imsak => 'Imsak';

  @override
  String prayerTimeArrived(String prayerName) {
    return '$prayerName time has arrived';
  }

  @override
  String get prayerReminder => 'Prayer Reminder';

  @override
  String prayerReminderBody(String prayerName) {
    return '$prayerName prayer in 15 minutes';
  }

  @override
  String get statusNow => 'Now';

  @override
  String get statusPassed => 'Passed';

  @override
  String get statusUpcoming => 'Upcoming';

  @override
  String get hadithToday => 'Hadith of the Day';

  @override
  String get dailyVerse => 'Daily Verse';

  @override
  String get ramadanMode => 'RAMADAN MODE';

  @override
  String get countdownToIftar => 'Iftar in';

  @override
  String get countdownToImsak => 'Imsak in';

  @override
  String get iftar => 'Iftar';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get prayerTimes => 'Prayer Times';

  @override
  String get calculationMethod => 'Calculation Method';

  @override
  String get madhab => 'Madhab';

  @override
  String get notifications => 'Notifications';

  @override
  String notificationFor(String prayerName) {
    return '$prayerName Notification';
  }

  @override
  String get testNotification => 'Test Notification';

  @override
  String get testNotificationSent => 'Test notification sent';

  @override
  String get testNotificationSubtitle => 'Send a test notification';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'Follow System';

  @override
  String get ramadanAutoMode => 'Auto Ramadan Mode';

  @override
  String get ramadanAutoModeSubtitle =>
      'Enable Ramadan theme during Ramadan month';

  @override
  String get language => 'Language';

  @override
  String get languageId => 'Bahasa Indonesia';

  @override
  String get languageEn => 'English';

  @override
  String get location => 'Location';

  @override
  String get currentLocation => 'Current Location';

  @override
  String get changeLocation => 'Change Location';

  @override
  String get useGpsLocation => 'Use GPS Location';

  @override
  String get detecting => 'Detecting...';

  @override
  String get detectingLocation => 'Detecting GPS location...';

  @override
  String get orSearchCity => 'or search city';

  @override
  String get searchCityHint => 'Search city name...';

  @override
  String get cityNotFound => 'City not found';

  @override
  String locationChangedTo(String city) {
    return 'Location changed to $city';
  }

  @override
  String get reloadingLocation => 'Reloading location...';

  @override
  String get about => 'About';

  @override
  String get appVersion => 'App Version';

  @override
  String get openSource => 'Open Source';

  @override
  String get selectCalculationMethod => 'Select Calculation Method';

  @override
  String get selectMadhab => 'Select Madhab';

  @override
  String get selectTheme => 'Select Theme';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get loading => 'Loading...';

  @override
  String get error => 'Error';

  @override
  String get cannotLoadLocation => 'Cannot load location';

  @override
  String get qiblaDirection => 'Qibla Direction';

  @override
  String qiblaBearing(String degrees) {
    return 'Bearing: $degrees°';
  }

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get qiblaTitle => 'Qibla Direction';

  @override
  String get qiblaInfo => 'Info';

  @override
  String get qiblaFromLocation => 'Qibla direction from your location';

  @override
  String get qiblaAligned => 'Facing Qibla';

  @override
  String get qiblaAdjust => 'Adjust direction';

  @override
  String get qiblaHowToTitle => 'How to Use';

  @override
  String get qiblaHowToBody =>
      '1. Make sure your device has a compass sensor\n\n2. Calibrate by moving the device in a figure-8 pattern\n\n3. Hold the device horizontally\n\n4. Rotate until the arrow points up\n\n5. That is the Qibla direction';

  @override
  String get qiblaUnderstood => 'Got it';

  @override
  String get qiblaCompassError =>
      'Compass sensor is unavailable or not calibrated';

  @override
  String get qiblaNoSensor =>
      'Device does not have a compass sensor or is not calibrated';

  @override
  String get qiblaLocationError => 'Failed to get location';

  @override
  String get retry => 'Retry';

  @override
  String get scheduleTitle => 'Prayer Schedule';

  @override
  String get scheduleDaily => 'Daily';

  @override
  String get scheduleWeekly => 'Weekly';

  @override
  String get scheduleMonthly => 'Monthly';

  @override
  String get scheduleRamadan => 'Ramadan';

  @override
  String get scheduleLoadError => 'Failed to load schedule';

  @override
  String get scheduleLoadingLocation => 'Loading location...';

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get shareSchedule => 'Share schedule';

  @override
  String get backToToday => 'Back to today';

  @override
  String get sharedFrom => 'Shared from AyoSalat';

  @override
  String andMoreDays(int count) {
    return '... and $count more days';
  }

  @override
  String get scheduleMethod => 'Method';

  @override
  String get day => 'Day';

  @override
  String get date => 'Date';

  @override
  String get breakFast => 'Iftar';

  @override
  String get dua => 'Dua';

  @override
  String get dzikir => 'Dhikr';

  @override
  String get favorites => 'Favorites';

  @override
  String get search => 'Search';

  @override
  String get share => 'Share';

  @override
  String get noFavorites => 'No favorites yet';

  @override
  String get onboardingTitle => 'Welcome to AyoSalat';

  @override
  String get onboardingSubtitle =>
      'Initial setup so prayer schedule matches your location and preferences.';

  @override
  String get onboardingCalcMethod => '1) Calculation method';

  @override
  String get onboardingMadhab => '2) Madhab';

  @override
  String get onboardingLocation => '3) Location';

  @override
  String get onboardingLocationSub =>
      'Auto-detect location for accurate prayer times';

  @override
  String get onboardingActivate => 'Activate';

  @override
  String get onboardingNotification => '4) Prayer reminder notifications';

  @override
  String get onboardingNotificationSub =>
      'Enable notifications (no adzan sound)';

  @override
  String get onboardingStart => 'Start Using App';

  @override
  String get onboardingComplete => 'Setup complete. Enjoy using AyoSalat!';

  @override
  String get locationUpdated => 'Location updated successfully';

  @override
  String get dzikirCounter => 'Dhikr Counter';

  @override
  String get dzikirEndSession => 'End session';

  @override
  String get dzikirProgress => 'Progress';

  @override
  String get dzikirCurrentPhrase => 'Current Phrase';

  @override
  String get dzikirResetPhrase => 'Reset Phrase?';

  @override
  String get dzikirResetConfirm =>
      'Are you sure you want to reset the current phrase?';

  @override
  String get dzikirEndTitle => 'End Session?';

  @override
  String get dzikirEndConfirm => 'Are you sure you want to end this session?';

  @override
  String get dzikirComplete => 'Dhikr Complete';

  @override
  String get dzikirExcellent => 'Excellent!';

  @override
  String get dzikirCompleteMsg => 'You have completed the dhikr program';

  @override
  String get dzikirTotalDhikr => 'Total Dhikr:';

  @override
  String get dzikirTimeSpent => 'Time Spent:';

  @override
  String get dzikirBackToPrograms => 'Back to Programs';

  @override
  String get dzikirRepeat => 'Repeat Program';

  @override
  String get dzikirStartProgram => 'Start Program';

  @override
  String get cancel => 'Cancel';

  @override
  String get reset => 'Reset';

  @override
  String get end => 'End';

  @override
  String get duaDetails => 'Dua Details';

  @override
  String get duaTransliteration => 'Transliteration';

  @override
  String get duaEnglishTranslation => 'English Translation';

  @override
  String get duaIndonesianTranslation => 'Indonesian Translation';

  @override
  String get duaSource => 'Source';

  @override
  String get duaShare => 'Share Dua';

  @override
  String get duaNoCategoryItems => 'No duas in this category';

  @override
  String get duaCategories => 'Categories';

  @override
  String get duaFavoritesTab => 'Favorites';

  @override
  String get duaSearchHint => 'Search dua...';

  @override
  String get duaNoResults => 'No duas found';

  @override
  String duaCountLabel(int count) {
    return '$count duas';
  }

  @override
  String get duaRemoveFromFavorites => 'Remove from favorites';

  @override
  String get duaAddToFavorites => 'Add to favorites';

  @override
  String dzikirTotalCount(int count) {
    return 'Total: $count dhikr';
  }

  @override
  String get dzikirNoPhraseError => 'Error: No phrase data';

  @override
  String get scheduleDailyTitle => 'Daily Schedule';

  @override
  String get scheduleWeeklyTitle => 'Weekly Schedule';

  @override
  String get scheduleMonthlyTitle => 'Monthly Schedule';

  @override
  String get scheduleRamadanFullTitle => 'Ramadan 30-Day Schedule';

  @override
  String scheduleMethodLabel(String method, String madhab) {
    return 'Method: $method | Madhab: $madhab';
  }

  @override
  String get schedulePdfShareText => 'Prayer schedule PDF from AyoSalat';

  @override
  String get schedulePdfShareSubject => 'AyoSalat Prayer Schedule (PDF)';

  @override
  String get scheduleShareSubject => 'AyoSalat Prayer Schedule';

  @override
  String scheduleRamadanYear(int year) {
    return 'Ramadan $year AH';
  }

  @override
  String get noFavoriteDuas => 'No favorite duas yet';
}
