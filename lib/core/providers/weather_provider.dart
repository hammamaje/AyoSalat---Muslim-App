import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/weather.dart';
import '../../data/services/weather_service.dart';
import 'location_provider.dart';

final weatherServiceProvider = Provider((ref) => WeatherService());

/// Fetches current weather for the active location.
///
/// Auto-refreshes when [currentLocationProvider] changes.
final currentWeatherProvider = FutureProvider<Weather>((ref) async {
  final location = await ref.watch(currentLocationProvider.future);
  final service = ref.watch(weatherServiceProvider);
  return service.getCurrentWeather(location.latitude, location.longitude);
});
