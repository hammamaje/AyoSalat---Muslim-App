import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../models/location_point.dart';

class LocationService {
  Future<bool> checkLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  Future<LocationPoint> getCurrentLocation() async {
    final hasPermission = await checkLocationPermission();
    if (!hasPermission) {
      // Return default location (Jakarta) if permission denied
      return const LocationPoint(
        latitude: -6.2088,
        longitude: 106.8456,
        city: 'Jakarta',
      );
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );

      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      final placemark = placemarks.first;
      final city = placemark.locality ??
          placemark.subAdministrativeArea ??
          placemark.administrativeArea ??
          'Unknown';

      return LocationPoint(
        latitude: position.latitude,
        longitude: position.longitude,
        city: city,
      );
    } catch (e) {
      // Return default location on error
      return const LocationPoint(
        latitude: -6.2088,
        longitude: 106.8456,
        city: 'Jakarta',
      );
    }
  }

  Future<List<LocationPoint>> searchCities(String query) async {
    try {
      final locations = await locationFromAddress(query);
      final List<LocationPoint> results = [];

      for (final location in locations) {
        final placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );

        if (placemarks.isNotEmpty) {
          final placemark = placemarks.first;
          final city = placemark.locality ??
              placemark.subAdministrativeArea ??
              'Unknown';

          results.add(LocationPoint(
            latitude: location.latitude,
            longitude: location.longitude,
            city: city,
          ));
        }
      }

      return results;
    } catch (e) {
      return [];
    }
  }
}
