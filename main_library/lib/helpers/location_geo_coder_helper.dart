
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';

// import 'package:location/location.dart';
// import 'package:location/location.dart';
// import 'package:location_plus/location_plus.dart';
import 'package:geocoder_plus/geocoder_plus.dart';


class LocationGeoCoderHelper {

  static Future<List<Address>> requestFullAddress(
      LatLng location, String apiKey) async {
    GoogleGeocoding googleService = GoogleGeocoding(
      apiKey,
      language: 'en',
    );

    final coordinates = Coordinates(location.latitude, location.longitude);
    return googleService.findAddressesFromCoordinates(coordinates);
  }
}
