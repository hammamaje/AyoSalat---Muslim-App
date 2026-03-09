import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appName.
  ///
  /// In id, this message translates to:
  /// **'AyoSalat'**
  String get appName;

  /// No description provided for @home.
  ///
  /// In id, this message translates to:
  /// **'Beranda'**
  String get home;

  /// No description provided for @schedule.
  ///
  /// In id, this message translates to:
  /// **'Jadwal'**
  String get schedule;

  /// No description provided for @qibla.
  ///
  /// In id, this message translates to:
  /// **'Kiblat'**
  String get qibla;

  /// No description provided for @duaDzikir.
  ///
  /// In id, this message translates to:
  /// **'Doa & Dzikir'**
  String get duaDzikir;

  /// No description provided for @settings.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get settings;

  /// No description provided for @nextPrayer.
  ///
  /// In id, this message translates to:
  /// **'Waktu Sholat Berikutnya'**
  String get nextPrayer;

  /// No description provided for @remaining.
  ///
  /// In id, this message translates to:
  /// **'lagi'**
  String get remaining;

  /// No description provided for @fajr.
  ///
  /// In id, this message translates to:
  /// **'Subuh'**
  String get fajr;

  /// No description provided for @dhuhr.
  ///
  /// In id, this message translates to:
  /// **'Dzuhur'**
  String get dhuhr;

  /// No description provided for @asr.
  ///
  /// In id, this message translates to:
  /// **'Ashar'**
  String get asr;

  /// No description provided for @maghrib.
  ///
  /// In id, this message translates to:
  /// **'Maghrib'**
  String get maghrib;

  /// No description provided for @isha.
  ///
  /// In id, this message translates to:
  /// **'Isya'**
  String get isha;

  /// No description provided for @sunrise.
  ///
  /// In id, this message translates to:
  /// **'Syuruq'**
  String get sunrise;

  /// No description provided for @imsak.
  ///
  /// In id, this message translates to:
  /// **'Imsak'**
  String get imsak;

  /// No description provided for @prayerTimeArrived.
  ///
  /// In id, this message translates to:
  /// **'Waktu {prayerName} telah tiba'**
  String prayerTimeArrived(String prayerName);

  /// No description provided for @prayerReminder.
  ///
  /// In id, this message translates to:
  /// **'Pengingat Sholat'**
  String get prayerReminder;

  /// No description provided for @prayerReminderBody.
  ///
  /// In id, this message translates to:
  /// **'Sholat {prayerName} dalam 15 menit lagi'**
  String prayerReminderBody(String prayerName);

  /// No description provided for @statusNow.
  ///
  /// In id, this message translates to:
  /// **'Sekarang'**
  String get statusNow;

  /// No description provided for @statusPassed.
  ///
  /// In id, this message translates to:
  /// **'Sudah lewat'**
  String get statusPassed;

  /// No description provided for @statusUpcoming.
  ///
  /// In id, this message translates to:
  /// **'Akan datang'**
  String get statusUpcoming;

  /// No description provided for @hadithToday.
  ///
  /// In id, this message translates to:
  /// **'Hadits Hari Ini'**
  String get hadithToday;

  /// No description provided for @dailyVerse.
  ///
  /// In id, this message translates to:
  /// **'Ayat Harian'**
  String get dailyVerse;

  /// No description provided for @ramadanMode.
  ///
  /// In id, this message translates to:
  /// **'RAMADAN MODE'**
  String get ramadanMode;

  /// No description provided for @countdownToIftar.
  ///
  /// In id, this message translates to:
  /// **'Buka dalam'**
  String get countdownToIftar;

  /// No description provided for @countdownToImsak.
  ///
  /// In id, this message translates to:
  /// **'Imsak dalam'**
  String get countdownToImsak;

  /// No description provided for @iftar.
  ///
  /// In id, this message translates to:
  /// **'Berbuka'**
  String get iftar;

  /// No description provided for @settingsTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get settingsTitle;

  /// No description provided for @prayerTimes.
  ///
  /// In id, this message translates to:
  /// **'Waktu Sholat'**
  String get prayerTimes;

  /// No description provided for @calculationMethod.
  ///
  /// In id, this message translates to:
  /// **'Metode Kalkulasi'**
  String get calculationMethod;

  /// No description provided for @madhab.
  ///
  /// In id, this message translates to:
  /// **'Mazhab'**
  String get madhab;

  /// No description provided for @notifications.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi'**
  String get notifications;

  /// No description provided for @notificationFor.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi {prayerName}'**
  String notificationFor(String prayerName);

  /// No description provided for @testNotification.
  ///
  /// In id, this message translates to:
  /// **'Test Notifikasi'**
  String get testNotification;

  /// No description provided for @testNotificationSent.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi test dikirim'**
  String get testNotificationSent;

  /// No description provided for @testNotificationSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Kirim notifikasi percobaan'**
  String get testNotificationSubtitle;

  /// No description provided for @appearance.
  ///
  /// In id, this message translates to:
  /// **'Tampilan'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In id, this message translates to:
  /// **'Tema'**
  String get theme;

  /// No description provided for @themeLight.
  ///
  /// In id, this message translates to:
  /// **'Terang'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In id, this message translates to:
  /// **'Gelap'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In id, this message translates to:
  /// **'Ikuti Sistem'**
  String get themeSystem;

  /// No description provided for @ramadanAutoMode.
  ///
  /// In id, this message translates to:
  /// **'Mode Ramadan Otomatis'**
  String get ramadanAutoMode;

  /// No description provided for @ramadanAutoModeSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan tema Ramadan saat bulan Ramadan'**
  String get ramadanAutoModeSubtitle;

  /// No description provided for @language.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get language;

  /// No description provided for @languageId.
  ///
  /// In id, this message translates to:
  /// **'Bahasa Indonesia'**
  String get languageId;

  /// No description provided for @languageEn.
  ///
  /// In id, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @location.
  ///
  /// In id, this message translates to:
  /// **'Lokasi'**
  String get location;

  /// No description provided for @currentLocation.
  ///
  /// In id, this message translates to:
  /// **'Lokasi Saat Ini'**
  String get currentLocation;

  /// No description provided for @changeLocation.
  ///
  /// In id, this message translates to:
  /// **'Ubah Lokasi'**
  String get changeLocation;

  /// No description provided for @useGpsLocation.
  ///
  /// In id, this message translates to:
  /// **'Gunakan Lokasi GPS'**
  String get useGpsLocation;

  /// No description provided for @detecting.
  ///
  /// In id, this message translates to:
  /// **'Mendeteksi...'**
  String get detecting;

  /// No description provided for @detectingLocation.
  ///
  /// In id, this message translates to:
  /// **'Mendeteksi lokasi GPS...'**
  String get detectingLocation;

  /// No description provided for @orSearchCity.
  ///
  /// In id, this message translates to:
  /// **'atau cari kota'**
  String get orSearchCity;

  /// No description provided for @searchCityHint.
  ///
  /// In id, this message translates to:
  /// **'Cari nama kota...'**
  String get searchCityHint;

  /// No description provided for @cityNotFound.
  ///
  /// In id, this message translates to:
  /// **'Kota tidak ditemukan'**
  String get cityNotFound;

  /// No description provided for @locationChangedTo.
  ///
  /// In id, this message translates to:
  /// **'Lokasi diubah ke {city}'**
  String locationChangedTo(String city);

  /// No description provided for @reloadingLocation.
  ///
  /// In id, this message translates to:
  /// **'Memuat ulang lokasi...'**
  String get reloadingLocation;

  /// No description provided for @about.
  ///
  /// In id, this message translates to:
  /// **'Tentang'**
  String get about;

  /// No description provided for @appVersion.
  ///
  /// In id, this message translates to:
  /// **'Versi Aplikasi'**
  String get appVersion;

  /// No description provided for @openSource.
  ///
  /// In id, this message translates to:
  /// **'Open Source'**
  String get openSource;

  /// No description provided for @selectCalculationMethod.
  ///
  /// In id, this message translates to:
  /// **'Pilih Metode Kalkulasi'**
  String get selectCalculationMethod;

  /// No description provided for @selectMadhab.
  ///
  /// In id, this message translates to:
  /// **'Pilih Mazhab'**
  String get selectMadhab;

  /// No description provided for @selectTheme.
  ///
  /// In id, this message translates to:
  /// **'Pilih Tema'**
  String get selectTheme;

  /// No description provided for @selectLanguage.
  ///
  /// In id, this message translates to:
  /// **'Pilih Bahasa'**
  String get selectLanguage;

  /// No description provided for @loading.
  ///
  /// In id, this message translates to:
  /// **'Memuat...'**
  String get loading;

  /// No description provided for @error.
  ///
  /// In id, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @cannotLoadLocation.
  ///
  /// In id, this message translates to:
  /// **'Tidak dapat memuat lokasi'**
  String get cannotLoadLocation;

  /// No description provided for @qiblaDirection.
  ///
  /// In id, this message translates to:
  /// **'Arah Kiblat'**
  String get qiblaDirection;

  /// No description provided for @qiblaBearing.
  ///
  /// In id, this message translates to:
  /// **'Bearing: {degrees}°'**
  String qiblaBearing(String degrees);

  /// No description provided for @daily.
  ///
  /// In id, this message translates to:
  /// **'Harian'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In id, this message translates to:
  /// **'Mingguan'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In id, this message translates to:
  /// **'Bulanan'**
  String get monthly;

  /// No description provided for @qiblaTitle.
  ///
  /// In id, this message translates to:
  /// **'Arah Kiblat'**
  String get qiblaTitle;

  /// No description provided for @qiblaInfo.
  ///
  /// In id, this message translates to:
  /// **'Informasi'**
  String get qiblaInfo;

  /// No description provided for @qiblaFromLocation.
  ///
  /// In id, this message translates to:
  /// **'Arah Kiblat dari lokasi Anda'**
  String get qiblaFromLocation;

  /// No description provided for @qiblaAligned.
  ///
  /// In id, this message translates to:
  /// **'Menghadap Kiblat'**
  String get qiblaAligned;

  /// No description provided for @qiblaAdjust.
  ///
  /// In id, this message translates to:
  /// **'Sesuaikan arah'**
  String get qiblaAdjust;

  /// No description provided for @qiblaHowToTitle.
  ///
  /// In id, this message translates to:
  /// **'Cara Menggunakan'**
  String get qiblaHowToTitle;

  /// No description provided for @qiblaHowToBody.
  ///
  /// In id, this message translates to:
  /// **'1. Pastikan device Anda memiliki sensor kompas\n\n2. Kalibrasi kompas dengan menggerakkan device membentuk angka 8\n\n3. Pegang device secara horizontal\n\n4. Putar badan hingga panah menunjuk ke atas\n\n5. Arah tersebut adalah arah Kiblat'**
  String get qiblaHowToBody;

  /// No description provided for @qiblaUnderstood.
  ///
  /// In id, this message translates to:
  /// **'Mengerti'**
  String get qiblaUnderstood;

  /// No description provided for @qiblaCompassError.
  ///
  /// In id, this message translates to:
  /// **'Sensor kompas tidak tersedia atau tidak dikalibrasi dengan benar'**
  String get qiblaCompassError;

  /// No description provided for @qiblaNoSensor.
  ///
  /// In id, this message translates to:
  /// **'Device tidak memiliki sensor kompas atau belum dikalibrasi'**
  String get qiblaNoSensor;

  /// No description provided for @qiblaLocationError.
  ///
  /// In id, this message translates to:
  /// **'Gagal mendapatkan lokasi'**
  String get qiblaLocationError;

  /// No description provided for @retry.
  ///
  /// In id, this message translates to:
  /// **'Coba Lagi'**
  String get retry;

  /// No description provided for @scheduleTitle.
  ///
  /// In id, this message translates to:
  /// **'Jadwal Sholat'**
  String get scheduleTitle;

  /// No description provided for @scheduleDaily.
  ///
  /// In id, this message translates to:
  /// **'Harian'**
  String get scheduleDaily;

  /// No description provided for @scheduleWeekly.
  ///
  /// In id, this message translates to:
  /// **'Mingguan'**
  String get scheduleWeekly;

  /// No description provided for @scheduleMonthly.
  ///
  /// In id, this message translates to:
  /// **'Bulanan'**
  String get scheduleMonthly;

  /// No description provided for @scheduleRamadan.
  ///
  /// In id, this message translates to:
  /// **'Ramadan'**
  String get scheduleRamadan;

  /// No description provided for @scheduleLoadError.
  ///
  /// In id, this message translates to:
  /// **'Gagal memuat jadwal'**
  String get scheduleLoadError;

  /// No description provided for @scheduleLoadingLocation.
  ///
  /// In id, this message translates to:
  /// **'Memuat lokasi...'**
  String get scheduleLoadingLocation;

  /// No description provided for @exportPdf.
  ///
  /// In id, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// No description provided for @shareSchedule.
  ///
  /// In id, this message translates to:
  /// **'Bagikan jadwal'**
  String get shareSchedule;

  /// No description provided for @backToToday.
  ///
  /// In id, this message translates to:
  /// **'Kembali ke hari ini'**
  String get backToToday;

  /// No description provided for @sharedFrom.
  ///
  /// In id, this message translates to:
  /// **'Dibagikan dari AyoSalat'**
  String get sharedFrom;

  /// No description provided for @andMoreDays.
  ///
  /// In id, this message translates to:
  /// **'... dan {count} hari lainnya'**
  String andMoreDays(int count);

  /// No description provided for @scheduleMethod.
  ///
  /// In id, this message translates to:
  /// **'Metode'**
  String get scheduleMethod;

  /// No description provided for @day.
  ///
  /// In id, this message translates to:
  /// **'Hari'**
  String get day;

  /// No description provided for @date.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get date;

  /// No description provided for @breakFast.
  ///
  /// In id, this message translates to:
  /// **'Buka'**
  String get breakFast;

  /// No description provided for @dua.
  ///
  /// In id, this message translates to:
  /// **'Doa'**
  String get dua;

  /// No description provided for @dzikir.
  ///
  /// In id, this message translates to:
  /// **'Dzikir'**
  String get dzikir;

  /// No description provided for @favorites.
  ///
  /// In id, this message translates to:
  /// **'Favorit'**
  String get favorites;

  /// No description provided for @search.
  ///
  /// In id, this message translates to:
  /// **'Cari'**
  String get search;

  /// No description provided for @share.
  ///
  /// In id, this message translates to:
  /// **'Bagikan'**
  String get share;

  /// No description provided for @noFavorites.
  ///
  /// In id, this message translates to:
  /// **'Belum ada favorit'**
  String get noFavorites;

  /// No description provided for @onboardingTitle.
  ///
  /// In id, this message translates to:
  /// **'Selamat Datang di AyoSalat'**
  String get onboardingTitle;

  /// No description provided for @onboardingSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Setup awal agar jadwal sholat sesuai lokasi dan preferensi Anda.'**
  String get onboardingSubtitle;

  /// No description provided for @onboardingCalcMethod.
  ///
  /// In id, this message translates to:
  /// **'1) Metode kalkulasi'**
  String get onboardingCalcMethod;

  /// No description provided for @onboardingMadhab.
  ///
  /// In id, this message translates to:
  /// **'2) Mazhab'**
  String get onboardingMadhab;

  /// No description provided for @onboardingLocation.
  ///
  /// In id, this message translates to:
  /// **'3) Lokasi'**
  String get onboardingLocation;

  /// No description provided for @onboardingLocationSub.
  ///
  /// In id, this message translates to:
  /// **'Deteksi otomatis lokasi untuk akurasi waktu sholat'**
  String get onboardingLocationSub;

  /// No description provided for @onboardingActivate.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan'**
  String get onboardingActivate;

  /// No description provided for @onboardingNotification.
  ///
  /// In id, this message translates to:
  /// **'4) Notifikasi pengingat sholat'**
  String get onboardingNotification;

  /// No description provided for @onboardingNotificationSub.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan notifikasi (tanpa suara adzan)'**
  String get onboardingNotificationSub;

  /// No description provided for @onboardingStart.
  ///
  /// In id, this message translates to:
  /// **'Mulai Pakai Aplikasi'**
  String get onboardingStart;

  /// No description provided for @onboardingComplete.
  ///
  /// In id, this message translates to:
  /// **'Onboarding selesai. Selamat menggunakan AyoSalat!'**
  String get onboardingComplete;

  /// No description provided for @locationUpdated.
  ///
  /// In id, this message translates to:
  /// **'Lokasi berhasil diperbarui'**
  String get locationUpdated;

  /// No description provided for @dzikirCounter.
  ///
  /// In id, this message translates to:
  /// **'Penghitung Dzikir'**
  String get dzikirCounter;

  /// No description provided for @dzikirEndSession.
  ///
  /// In id, this message translates to:
  /// **'Akhiri sesi'**
  String get dzikirEndSession;

  /// No description provided for @dzikirProgress.
  ///
  /// In id, this message translates to:
  /// **'Progress'**
  String get dzikirProgress;

  /// No description provided for @dzikirCurrentPhrase.
  ///
  /// In id, this message translates to:
  /// **'Kalimat Saat Ini'**
  String get dzikirCurrentPhrase;

  /// No description provided for @dzikirResetPhrase.
  ///
  /// In id, this message translates to:
  /// **'Reset Kalimat?'**
  String get dzikirResetPhrase;

  /// No description provided for @dzikirResetConfirm.
  ///
  /// In id, this message translates to:
  /// **'Apakah Anda yakin ingin mereset kalimat ini?'**
  String get dzikirResetConfirm;

  /// No description provided for @dzikirEndTitle.
  ///
  /// In id, this message translates to:
  /// **'Akhiri Sesi?'**
  String get dzikirEndTitle;

  /// No description provided for @dzikirEndConfirm.
  ///
  /// In id, this message translates to:
  /// **'Apakah Anda yakin ingin mengakhiri sesi ini?'**
  String get dzikirEndConfirm;

  /// No description provided for @dzikirComplete.
  ///
  /// In id, this message translates to:
  /// **'Dzikir Selesai'**
  String get dzikirComplete;

  /// No description provided for @dzikirExcellent.
  ///
  /// In id, this message translates to:
  /// **'Luar Biasa!'**
  String get dzikirExcellent;

  /// No description provided for @dzikirCompleteMsg.
  ///
  /// In id, this message translates to:
  /// **'Anda telah menyelesaikan program dzikir'**
  String get dzikirCompleteMsg;

  /// No description provided for @dzikirTotalDhikr.
  ///
  /// In id, this message translates to:
  /// **'Total Dzikir:'**
  String get dzikirTotalDhikr;

  /// No description provided for @dzikirTimeSpent.
  ///
  /// In id, this message translates to:
  /// **'Waktu:'**
  String get dzikirTimeSpent;

  /// No description provided for @dzikirBackToPrograms.
  ///
  /// In id, this message translates to:
  /// **'Kembali ke Program'**
  String get dzikirBackToPrograms;

  /// No description provided for @dzikirRepeat.
  ///
  /// In id, this message translates to:
  /// **'Ulangi Program'**
  String get dzikirRepeat;

  /// No description provided for @dzikirStartProgram.
  ///
  /// In id, this message translates to:
  /// **'Mulai Program'**
  String get dzikirStartProgram;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @reset.
  ///
  /// In id, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @end.
  ///
  /// In id, this message translates to:
  /// **'Akhiri'**
  String get end;

  /// No description provided for @duaDetails.
  ///
  /// In id, this message translates to:
  /// **'Detail Doa'**
  String get duaDetails;

  /// No description provided for @duaTransliteration.
  ///
  /// In id, this message translates to:
  /// **'Transliterasi'**
  String get duaTransliteration;

  /// No description provided for @duaEnglishTranslation.
  ///
  /// In id, this message translates to:
  /// **'Terjemahan Bahasa Inggris'**
  String get duaEnglishTranslation;

  /// No description provided for @duaIndonesianTranslation.
  ///
  /// In id, this message translates to:
  /// **'Terjemahan Bahasa Indonesia'**
  String get duaIndonesianTranslation;

  /// No description provided for @duaSource.
  ///
  /// In id, this message translates to:
  /// **'Sumber'**
  String get duaSource;

  /// No description provided for @duaShare.
  ///
  /// In id, this message translates to:
  /// **'Bagikan Doa'**
  String get duaShare;

  /// No description provided for @duaNoCategoryItems.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada doa di kategori ini'**
  String get duaNoCategoryItems;

  /// No description provided for @duaCategories.
  ///
  /// In id, this message translates to:
  /// **'Kategori'**
  String get duaCategories;

  /// No description provided for @duaFavoritesTab.
  ///
  /// In id, this message translates to:
  /// **'Favorit'**
  String get duaFavoritesTab;

  /// No description provided for @duaSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari doa...'**
  String get duaSearchHint;

  /// No description provided for @duaNoResults.
  ///
  /// In id, this message translates to:
  /// **'Doa tidak ditemukan'**
  String get duaNoResults;

  /// No description provided for @duaCountLabel.
  ///
  /// In id, this message translates to:
  /// **'{count} doa'**
  String duaCountLabel(int count);

  /// No description provided for @duaRemoveFromFavorites.
  ///
  /// In id, this message translates to:
  /// **'Hapus dari favorit'**
  String get duaRemoveFromFavorites;

  /// No description provided for @duaAddToFavorites.
  ///
  /// In id, this message translates to:
  /// **'Tambah ke favorit'**
  String get duaAddToFavorites;

  /// No description provided for @dzikirTotalCount.
  ///
  /// In id, this message translates to:
  /// **'Total: {count} dzikir'**
  String dzikirTotalCount(int count);

  /// No description provided for @dzikirNoPhraseError.
  ///
  /// In id, this message translates to:
  /// **'Error: Data kalimat tidak ada'**
  String get dzikirNoPhraseError;

  /// No description provided for @scheduleDailyTitle.
  ///
  /// In id, this message translates to:
  /// **'Jadwal Harian'**
  String get scheduleDailyTitle;

  /// No description provided for @scheduleWeeklyTitle.
  ///
  /// In id, this message translates to:
  /// **'Jadwal Mingguan'**
  String get scheduleWeeklyTitle;

  /// No description provided for @scheduleMonthlyTitle.
  ///
  /// In id, this message translates to:
  /// **'Jadwal Bulanan'**
  String get scheduleMonthlyTitle;

  /// No description provided for @scheduleRamadanFullTitle.
  ///
  /// In id, this message translates to:
  /// **'Jadwal Ramadan 30 Hari'**
  String get scheduleRamadanFullTitle;

  /// No description provided for @scheduleMethodLabel.
  ///
  /// In id, this message translates to:
  /// **'Metode: {method} | Mazhab: {madhab}'**
  String scheduleMethodLabel(String method, String madhab);

  /// No description provided for @schedulePdfShareText.
  ///
  /// In id, this message translates to:
  /// **'Jadwal sholat PDF dari AyoSalat'**
  String get schedulePdfShareText;

  /// No description provided for @schedulePdfShareSubject.
  ///
  /// In id, this message translates to:
  /// **'Jadwal Sholat AyoSalat (PDF)'**
  String get schedulePdfShareSubject;

  /// No description provided for @scheduleShareSubject.
  ///
  /// In id, this message translates to:
  /// **'Jadwal Sholat AyoSalat'**
  String get scheduleShareSubject;

  /// No description provided for @scheduleRamadanYear.
  ///
  /// In id, this message translates to:
  /// **'Ramadan {year} H'**
  String scheduleRamadanYear(int year);

  /// No description provided for @noFavoriteDuas.
  ///
  /// In id, this message translates to:
  /// **'Belum ada doa favorit'**
  String get noFavoriteDuas;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
