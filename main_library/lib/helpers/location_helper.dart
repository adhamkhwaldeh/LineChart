import 'package:get_x_master/get_x_master.dart';
import 'package:location/location.dart';
import 'package:main_library/get_localization/base_l10s.dart';
import 'package:map_location_picker/map_location_picker.dart' hide Location;
import 'package:url_launcher/url_launcher_string.dart';

class LocationHelper {
  static void launchShareLocUrl(double latitude, double longitude) async {
    final url = 'http://maps.google.com/maps?q=$latitude,$longitude';
    if (await canLaunchUrlString(url)) {
      await launchUrlString(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  static bool notGrantedPermission(PermissionStatus status) {
    return status != PermissionStatus.granted &&
        status != PermissionStatus.grantedLimited;
  }

  static Future<LocationData?> requestCurrentLocation() async {
    Location location = Location();

    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return null;
      }
    }

    PermissionStatus permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (notGrantedPermission(permissionGranted)) {
        return null;
      }
    }

    return await location.getLocation();
  }

  static Future<void> requestLocation(
    LatLng? location,
    String apiKey,
    Function(double lat, double long) onSelectLocation,
  ) async {
    if (location == null) {
      final current = await requestCurrentLocation();
      if (current == null) return;
      location = LatLng(current.latitude, current.longitude);
    }

    final picked = await showMapLocationPicker(
      Get.context!,
      config: MapLocationPickerConfig(
        apiKey: apiKey,
        initialPosition: location,
        pinMode: PickerPinMode.centerPin,
        showBackButton: true,
        confirmButton: (context, onNext) => ElevatedButton(
          onPressed: onNext,
          child: Text(BaseL10S.pickHere.tr),
        ),
      ),
    );
    if (picked != null) {
      onSelectLocation(picked.latLng.latitude, picked.latLng.longitude);
    }
  }
}
