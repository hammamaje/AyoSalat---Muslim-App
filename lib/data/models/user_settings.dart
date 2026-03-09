class UserSettings {
  const UserSettings({
    required this.calculationMethod,
    required this.madhab,
    required this.city,
    required this.latitude,
    required this.longitude,
    required this.isDarkMode,
    required this.isRamadanMode,
    required this.notifEnabled,
    required this.adhanSound,
    required this.language,
  });

  final String calculationMethod;
  final String madhab;
  final String city;
  final double latitude;
  final double longitude;
  final bool isDarkMode;
  final bool isRamadanMode;
  final Map<String, bool> notifEnabled;
  final String adhanSound;
  final String language;

  factory UserSettings.initial() {
    return const UserSettings(
      calculationMethod: 'MWL',
      madhab: 'Shafi',
      city: 'Jakarta',
      latitude: -6.2088,
      longitude: 106.8456,
      isDarkMode: false,
      isRamadanMode: true,
      notifEnabled: {
        'fajr': true,
        'dhuhr': true,
        'asr': true,
        'maghrib': true,
        'isha': true,
      },
      adhanSound: 'default',
      language: 'id',
    );
  }

  UserSettings copyWith({
    String? calculationMethod,
    String? madhab,
    String? city,
    double? latitude,
    double? longitude,
    bool? isDarkMode,
    bool? isRamadanMode,
    Map<String, bool>? notifEnabled,
    String? adhanSound,
    String? language,
  }) {
    return UserSettings(
      calculationMethod: calculationMethod ?? this.calculationMethod,
      madhab: madhab ?? this.madhab,
      city: city ?? this.city,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isRamadanMode: isRamadanMode ?? this.isRamadanMode,
      notifEnabled: notifEnabled ?? this.notifEnabled,
      adhanSound: adhanSound ?? this.adhanSound,
      language: language ?? this.language,
    );
  }
}
