import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

/// Fetches current weather from the Open-Meteo API.
///
/// Open-Meteo is free and requires **no API key**.
class WeatherService {
  static const _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<Weather> getCurrentWeather(double latitude, double longitude) async {
    final url = Uri.parse(
      '$_baseUrl?latitude=$latitude&longitude=$longitude'
      '&current=temperature_2m,weather_code,wind_speed_10m'
      '&timezone=auto',
    );

    try {
      final response =
          await http.get(url).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        return Weather.fromJson(json.decode(response.body));
      }
      throw Exception('Weather API ${response.statusCode}');
    } catch (e) {
      throw Exception('Weather unavailable: $e');
    }
  }
}
