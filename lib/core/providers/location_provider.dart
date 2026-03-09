import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/location_point.dart';
import '../../data/models/user_settings.dart';
import '../../data/services/location_service.dart';
import '../../data/services/workmanager_service.dart';

final locationServiceProvider = Provider((ref) => LocationService());

/// Optional manual location override. When set, GPS detection is skipped.
final manualLocationProvider = StateProvider<LocationPoint?>((ref) => null);

final currentLocationProvider = FutureProvider<LocationPoint>((ref) async {
  // Return manual override immediately if the user has set one
  final manual = ref.watch(manualLocationProvider);
  if (manual != null) {
    // Persist for WorkManager + update settings city
    _persistLocation(ref, manual);
    return manual;
  }

  final locationService = ref.watch(locationServiceProvider);
  final location = await locationService.getCurrentLocation();

  // Persist the GPS-resolved location so WorkManager & settings stay in sync.
  _persistLocation(ref, location);
  return location;
});

/// Persist location to SharedPreferences and sync city into settingsProvider.
void _persistLocation(Ref ref, LocationPoint location) {
  // Update city in settings
  final settings = ref.read(settingsProvider);
  if (settings.city != location.city) {
    ref.read(settingsProvider.notifier).state = settings.copyWith(
      city: location.city,
      latitude: location.latitude,
      longitude: location.longitude,
    );
  }
  // Fire-and-forget persistence for WorkManager background access.
  SettingsPersistence.saveLocation(location).catchError(
    (e) => debugPrint('[AyoSalat] Location persist failed: $e'),
  );
}

final settingsProvider = StateProvider<UserSettings>((ref) {
  return UserSettings.initial();
});
