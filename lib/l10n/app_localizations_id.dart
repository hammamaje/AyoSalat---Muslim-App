// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'AyoSalat';

  @override
  String get home => 'Beranda';

  @override
  String get schedule => 'Jadwal';

  @override
  String get qibla => 'Kiblat';

  @override
  String get duaDzikir => 'Doa & Dzikir';

  @override
  String get settings => 'Pengaturan';

  @override
  String get nextPrayer => 'Waktu Sholat Berikutnya';

  @override
  String get remaining => 'lagi';

  @override
  String get fajr => 'Subuh';

  @override
  String get dhuhr => 'Dzuhur';

  @override
  String get asr => 'Ashar';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isya';

  @override
  String get sunrise => 'Syuruq';

  @override
  String get imsak => 'Imsak';

  @override
  String prayerTimeArrived(String prayerName) {
    return 'Waktu $prayerName telah tiba';
  }

  @override
  String get prayerReminder => 'Pengingat Sholat';

  @override
  String prayerReminderBody(String prayerName) {
    return 'Sholat $prayerName dalam 15 menit lagi';
  }

  @override
  String get statusNow => 'Sekarang';

  @override
  String get statusPassed => 'Sudah lewat';

  @override
  String get statusUpcoming => 'Akan datang';

  @override
  String get hadithToday => 'Hadits Hari Ini';

  @override
  String get dailyVerse => 'Ayat Harian';

  @override
  String get ramadanMode => 'RAMADAN MODE';

  @override
  String get countdownToIftar => 'Buka dalam';

  @override
  String get countdownToImsak => 'Imsak dalam';

  @override
  String get iftar => 'Berbuka';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get prayerTimes => 'Waktu Sholat';

  @override
  String get calculationMethod => 'Metode Kalkulasi';

  @override
  String get madhab => 'Mazhab';

  @override
  String get notifications => 'Notifikasi';

  @override
  String notificationFor(String prayerName) {
    return 'Notifikasi $prayerName';
  }

  @override
  String get testNotification => 'Test Notifikasi';

  @override
  String get testNotificationSent => 'Notifikasi test dikirim';

  @override
  String get testNotificationSubtitle => 'Kirim notifikasi percobaan';

  @override
  String get appearance => 'Tampilan';

  @override
  String get theme => 'Tema';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeSystem => 'Ikuti Sistem';

  @override
  String get ramadanAutoMode => 'Mode Ramadan Otomatis';

  @override
  String get ramadanAutoModeSubtitle =>
      'Aktifkan tema Ramadan saat bulan Ramadan';

  @override
  String get language => 'Bahasa';

  @override
  String get languageId => 'Bahasa Indonesia';

  @override
  String get languageEn => 'English';

  @override
  String get location => 'Lokasi';

  @override
  String get currentLocation => 'Lokasi Saat Ini';

  @override
  String get changeLocation => 'Ubah Lokasi';

  @override
  String get useGpsLocation => 'Gunakan Lokasi GPS';

  @override
  String get detecting => 'Mendeteksi...';

  @override
  String get detectingLocation => 'Mendeteksi lokasi GPS...';

  @override
  String get orSearchCity => 'atau cari kota';

  @override
  String get searchCityHint => 'Cari nama kota...';

  @override
  String get cityNotFound => 'Kota tidak ditemukan';

  @override
  String locationChangedTo(String city) {
    return 'Lokasi diubah ke $city';
  }

  @override
  String get reloadingLocation => 'Memuat ulang lokasi...';

  @override
  String get about => 'Tentang';

  @override
  String get appVersion => 'Versi Aplikasi';

  @override
  String get openSource => 'Open Source';

  @override
  String get selectCalculationMethod => 'Pilih Metode Kalkulasi';

  @override
  String get selectMadhab => 'Pilih Mazhab';

  @override
  String get selectTheme => 'Pilih Tema';

  @override
  String get selectLanguage => 'Pilih Bahasa';

  @override
  String get loading => 'Memuat...';

  @override
  String get error => 'Error';

  @override
  String get cannotLoadLocation => 'Tidak dapat memuat lokasi';

  @override
  String get qiblaDirection => 'Arah Kiblat';

  @override
  String qiblaBearing(String degrees) {
    return 'Bearing: $degrees°';
  }

  @override
  String get daily => 'Harian';

  @override
  String get weekly => 'Mingguan';

  @override
  String get monthly => 'Bulanan';

  @override
  String get qiblaTitle => 'Arah Kiblat';

  @override
  String get qiblaInfo => 'Informasi';

  @override
  String get qiblaFromLocation => 'Arah Kiblat dari lokasi Anda';

  @override
  String get qiblaAligned => 'Menghadap Kiblat';

  @override
  String get qiblaAdjust => 'Sesuaikan arah';

  @override
  String get qiblaHowToTitle => 'Cara Menggunakan';

  @override
  String get qiblaHowToBody =>
      '1. Pastikan device Anda memiliki sensor kompas\n\n2. Kalibrasi kompas dengan menggerakkan device membentuk angka 8\n\n3. Pegang device secara horizontal\n\n4. Putar badan hingga panah menunjuk ke atas\n\n5. Arah tersebut adalah arah Kiblat';

  @override
  String get qiblaUnderstood => 'Mengerti';

  @override
  String get qiblaCompassError =>
      'Sensor kompas tidak tersedia atau tidak dikalibrasi dengan benar';

  @override
  String get qiblaNoSensor =>
      'Device tidak memiliki sensor kompas atau belum dikalibrasi';

  @override
  String get qiblaLocationError => 'Gagal mendapatkan lokasi';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get scheduleTitle => 'Jadwal Sholat';

  @override
  String get scheduleDaily => 'Harian';

  @override
  String get scheduleWeekly => 'Mingguan';

  @override
  String get scheduleMonthly => 'Bulanan';

  @override
  String get scheduleRamadan => 'Ramadan';

  @override
  String get scheduleLoadError => 'Gagal memuat jadwal';

  @override
  String get scheduleLoadingLocation => 'Memuat lokasi...';

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get shareSchedule => 'Bagikan jadwal';

  @override
  String get backToToday => 'Kembali ke hari ini';

  @override
  String get sharedFrom => 'Dibagikan dari AyoSalat';

  @override
  String andMoreDays(int count) {
    return '... dan $count hari lainnya';
  }

  @override
  String get scheduleMethod => 'Metode';

  @override
  String get day => 'Hari';

  @override
  String get date => 'Tanggal';

  @override
  String get breakFast => 'Buka';

  @override
  String get dua => 'Doa';

  @override
  String get dzikir => 'Dzikir';

  @override
  String get favorites => 'Favorit';

  @override
  String get search => 'Cari';

  @override
  String get share => 'Bagikan';

  @override
  String get noFavorites => 'Belum ada favorit';

  @override
  String get onboardingTitle => 'Selamat Datang di AyoSalat';

  @override
  String get onboardingSubtitle =>
      'Setup awal agar jadwal sholat sesuai lokasi dan preferensi Anda.';

  @override
  String get onboardingCalcMethod => '1) Metode kalkulasi';

  @override
  String get onboardingMadhab => '2) Mazhab';

  @override
  String get onboardingLocation => '3) Lokasi';

  @override
  String get onboardingLocationSub =>
      'Deteksi otomatis lokasi untuk akurasi waktu sholat';

  @override
  String get onboardingActivate => 'Aktifkan';

  @override
  String get onboardingNotification => '4) Notifikasi pengingat sholat';

  @override
  String get onboardingNotificationSub =>
      'Aktifkan notifikasi (tanpa suara adzan)';

  @override
  String get onboardingStart => 'Mulai Pakai Aplikasi';

  @override
  String get onboardingComplete =>
      'Onboarding selesai. Selamat menggunakan AyoSalat!';

  @override
  String get locationUpdated => 'Lokasi berhasil diperbarui';

  @override
  String get dzikirCounter => 'Penghitung Dzikir';

  @override
  String get dzikirEndSession => 'Akhiri sesi';

  @override
  String get dzikirProgress => 'Progress';

  @override
  String get dzikirCurrentPhrase => 'Kalimat Saat Ini';

  @override
  String get dzikirResetPhrase => 'Reset Kalimat?';

  @override
  String get dzikirResetConfirm =>
      'Apakah Anda yakin ingin mereset kalimat ini?';

  @override
  String get dzikirEndTitle => 'Akhiri Sesi?';

  @override
  String get dzikirEndConfirm => 'Apakah Anda yakin ingin mengakhiri sesi ini?';

  @override
  String get dzikirComplete => 'Dzikir Selesai';

  @override
  String get dzikirExcellent => 'Luar Biasa!';

  @override
  String get dzikirCompleteMsg => 'Anda telah menyelesaikan program dzikir';

  @override
  String get dzikirTotalDhikr => 'Total Dzikir:';

  @override
  String get dzikirTimeSpent => 'Waktu:';

  @override
  String get dzikirBackToPrograms => 'Kembali ke Program';

  @override
  String get dzikirRepeat => 'Ulangi Program';

  @override
  String get dzikirStartProgram => 'Mulai Program';

  @override
  String get cancel => 'Batal';

  @override
  String get reset => 'Reset';

  @override
  String get end => 'Akhiri';

  @override
  String get duaDetails => 'Detail Doa';

  @override
  String get duaTransliteration => 'Transliterasi';

  @override
  String get duaEnglishTranslation => 'Terjemahan Bahasa Inggris';

  @override
  String get duaIndonesianTranslation => 'Terjemahan Bahasa Indonesia';

  @override
  String get duaSource => 'Sumber';

  @override
  String get duaShare => 'Bagikan Doa';

  @override
  String get duaNoCategoryItems => 'Tidak ada doa di kategori ini';

  @override
  String get duaCategories => 'Kategori';

  @override
  String get duaFavoritesTab => 'Favorit';

  @override
  String get duaSearchHint => 'Cari doa...';

  @override
  String get duaNoResults => 'Doa tidak ditemukan';

  @override
  String duaCountLabel(int count) {
    return '$count doa';
  }

  @override
  String get duaRemoveFromFavorites => 'Hapus dari favorit';

  @override
  String get duaAddToFavorites => 'Tambah ke favorit';

  @override
  String dzikirTotalCount(int count) {
    return 'Total: $count dzikir';
  }

  @override
  String get dzikirNoPhraseError => 'Error: Data kalimat tidak ada';

  @override
  String get scheduleDailyTitle => 'Jadwal Harian';

  @override
  String get scheduleWeeklyTitle => 'Jadwal Mingguan';

  @override
  String get scheduleMonthlyTitle => 'Jadwal Bulanan';

  @override
  String get scheduleRamadanFullTitle => 'Jadwal Ramadan 30 Hari';

  @override
  String scheduleMethodLabel(String method, String madhab) {
    return 'Metode: $method | Mazhab: $madhab';
  }

  @override
  String get schedulePdfShareText => 'Jadwal sholat PDF dari AyoSalat';

  @override
  String get schedulePdfShareSubject => 'Jadwal Sholat AyoSalat (PDF)';

  @override
  String get scheduleShareSubject => 'Jadwal Sholat AyoSalat';

  @override
  String scheduleRamadanYear(int year) {
    return 'Ramadan $year H';
  }

  @override
  String get noFavoriteDuas => 'Belum ada doa favorit';
}
