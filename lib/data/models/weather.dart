/// Weather data model backed by Open-Meteo API.
///
/// Uses WMO weather interpretation codes for condition mapping.
class Weather {
  const Weather({
    required this.temperature,
    required this.weatherCode,
    required this.windSpeed,
  });

  final double temperature;
  final int weatherCode;
  final double windSpeed;

  /// Human-readable description derived from WMO weather code.
  String get description => _wmoDescription(weatherCode);

  /// Emoji icon derived from WMO weather code.
  String get icon => _wmoIcon(weatherCode);

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    return Weather(
      temperature: (current['temperature_2m'] as num).toDouble(),
      weatherCode: (current['weather_code'] as num).toInt(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
    );
  }

  static String _wmoDescription(int code) {
    if (code == 0) return 'Cerah';
    if (code <= 3) return 'Berawan';
    if (code <= 48) return 'Berkabut';
    if (code <= 55) return 'Gerimis';
    if (code <= 65) return 'Hujan';
    if (code <= 75) return 'Salju';
    if (code <= 82) return 'Hujan Lebat';
    if (code <= 99) return 'Badai Petir';
    return '';
  }

  static String _wmoIcon(int code) {
    if (code == 0) return '☀️';
    if (code <= 3) return '⛅';
    if (code <= 48) return '🌫️';
    if (code <= 55) return '🌦️';
    if (code <= 65) return '🌧️';
    if (code <= 75) return '❄️';
    if (code <= 82) return '🌧️';
    if (code <= 99) return '⛈️';
    return '🌤️';
  }
}
