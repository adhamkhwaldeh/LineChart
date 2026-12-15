import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:main_library/helpers/location_helper.dart';

class LocationGeoLocatorHelper {
  static Future<void> requestLocationFromCoordination(
    double? lat,
    double? long,
    String apiKey,
    Function(double lat, double long) onSelectLocation,
  ) {
    LatLng? location = (lat != null && long != null) ? LatLng(lat, long) : null;
    return requestLocation(location, apiKey, onSelectLocation);
  }

  static Future<void> requestLocation(
    LatLng? location,
    String apiKey,
    Function(double lat, double long) onSelectLocation,
  ) async {
    if (location == null) {
      try {
        final position = await Geolocator.getCurrentPosition();
        location = LatLng(position.latitude, position.longitude);
      } on Exception {
        location = const LatLng(0, 0);
      }
    }
    await LocationHelper.requestLocation(location, apiKey, onSelectLocation);
  }
}
