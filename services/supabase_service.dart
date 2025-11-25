import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SupabaseService {
  /// Calculate fare based on distance between two locations
  /// Returns fare in cents (or smallest currency unit)
  /// Base fare: 50 units, per km: 10 units
  static Future<int?> calculateFare(LatLng origin, LatLng destination) async {
    try {
      // Calculate distance in meters
      double distanceInMeters = Geolocator.distanceBetween(
        origin.latitude,
        origin.longitude,
        destination.latitude,
        destination.longitude,
      );

      // Convert to kilometers
      double distanceInKm = distanceInMeters / 1000;

      // Calculate fare: base fare + (distance * rate per km)
      // Base fare: 50, Rate per km: 10
      int fare = (50 + (distanceInKm * 10)).round();

      return fare;
    } catch (e) {
      return null;
    }
  }
}

