import 'dart:developer';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_location_picker/google_maps_location_picker.dart';
// import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';

// import 'package:location/location.dart';
// import 'package:location/location.dart';
import 'package:geolocator/geolocator.dart';
// import 'package:location_plus/location_plus.dart';
import 'package:main_library/get_localization/base_l10s.dart';

class LocationGeoLocatorHelper {
  // static bool notGrantedPermission(PermissionStatus status) {
  //   return status != PermissionStatus.authorizedAlways &&
  //       status != PermissionStatus.authorizedWhenInUse;
  // }

  static Future<void> requestLocationFromCoordination(
    double? lat,
    double? long,
    String apiKey,
    Function(double lat, double long) onSelectLocation,
  ) {
    LatLng? location = (lat != null && long != null) ? LatLng(lat, long) : null;
    return requestLocation(location, apiKey, onSelectLocation);
  }

  static Future<void> requestLocation(LatLng? location, String apiKey,
      Function(double lat, double long) onSelectLocation) async {
    try {
      if (location == null) {
        var result = await Geolocator.getCurrentPosition();
        location = LatLng(result.latitude, result.longitude);
        // Location location = Location();
        //   bool serviceEnabled;
        // PermissionStatus permissionGranted;

        //   // _serviceEnabled = await isGPSEnabled();
        //   // if (!_serviceEnabled) {
        //   //   _serviceEnabled = await requestService();
        //   //   if (!_serviceEnabled) {
        //   //     return;
        //   //   }
        //   // }//TODO need to be checked

        //   // _permissionGranted = await getPermissionStatus();
        //   // if (_permissionGranted == PermissionStatus.denied) {
        //   //   _permissionGranted = await requestPermission();
        //   //   if (_permissionGranted != PermissionStatus.authorizedAlways &&
        //   //       _permissionGranted != PermissionStatus.authorizedWhenInUse) {
        //   //     return;
        //   //   }
        //   // }

        //   permissionGranted = await getPermissionStatus();
        //   if (notGrantedPermission(permissionGranted)) {
        //     permissionGranted = await requestPermission();
        //     if (notGrantedPermission(permissionGranted)) {
        //       return;
        //     }
        //   }

        //   var innerLocation = await getLocation(
        //     settings: LocationSettings(ignoreLastKnownPosition: true),
        //   );
        //   location = LatLng(innerLocation.latitude!, innerLocation.longitude!);
      }
    } catch (ex) {
      print("GoogleMapController");
    }

    late GoogleMapController mapController;
    // = await GoogleMapController.init(1,);

    Get.to(() => LocationPicker(
          // apiKey: "YOUR_GOOGLE_MAPS_API_KEY",
          apiKey: apiKey,
          initialPosition:
              LatLng(location?.latitude ?? 0.0, location?.longitude ?? 0.0),
          useCurrentLocation: false,
          selectInitialPosition: true,
          //usePlaceDetailSearch: true,
          onMapCreated: (controller) {
            mapController = controller;
          },
          onPlacePicked: (result) {
            onSelectLocation.call(
                result.geometry!.location.lat, result.geometry!.location.lng)();
            // addMessage(
            //     result.geometry!.location.lat.toString() +
            //         ";" +
            //         result.geometry!.location.lng.toString(),
            //     messageType: MessageType.location);
            // }
            // selectedPlace = result;
            Get.back();
            // Navigator.of(context).pop();
            // setState(() {});
          },
          //forceSearchOnZoomChanged: true,
          //automaticallyImplyAppBarLeading: false,
          //autocompleteLanguage: "ko",
          //region: 'au',
          //selectInitialPosition: true,
          selectedPlaceWidgetBuilder:
              (_, selectedPlace, state, isSearchBarFocused) {
            log("state: $state, isSearchBarFocused: $isSearchBarFocused");
            return
                // isSearchBarFocused
                //     ? Container()
                //     :
                FloatingCard(
              bottomPosition:
                  0.0, // MediaQuery.of(context) will cause rebuild. See MediaQuery document for the information.
              leftPosition: 0.0,
              rightPosition: 0.0,
              width: 500,
              borderRadius: BorderRadius.circular(12.0),
              child:
                  //  state == SearchingState.Searching
                  //     ? Center(child: CircularProgressIndicator())
                  //     :
                  TextButton(
                child: Text(
                  BaseL10S.pickHere.tr,
                  style: Get.textTheme.titleMedium,
                ),
                onPressed: () async {
                  final devicePixelRatio = Platform.isAndroid
                      ? MediaQuery.of(Get.context!).devicePixelRatio
                      : 1.0;
                  var latLng = await mapController.getLatLng(
                    ScreenCoordinate(
                      x: (Get.width * devicePixelRatio) ~/ 2.0,
                      y: (Get.height * devicePixelRatio) ~/ 2.0,
                    ),
                  );
                  onSelectLocation.call(latLng.latitude, latLng.longitude);

                  // IMPORTANT: You MUST manage selectedPlace data yourself as using this build will not invoke onPlacePicker as
                  //            this will override default 'Select here' Button.
                  log("do something with [selectedPlace] data");
                  Get.back();
                },
              ),
            );
          },
          // pinBuilder: (context, state) {
          //   if (state == PinState.Idle) {
          //     return Icon(Icons.favorite_border);
          //   } else {
          //     return Icon(Icons.favorite);
          //   }
          // },
        ));
  }
}
