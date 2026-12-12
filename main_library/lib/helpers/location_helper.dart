import 'dart:developer';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:google_maps_location_picker/google_maps_location_picker.dart';

import 'package:location/location.dart';
import 'package:main_library/get_localization/base_l10s.dart';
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
      var innerLocation = await requestCurrentLocation();
      location = LatLng(innerLocation!.latitude, innerLocation.longitude);
    }

    late GoogleMapController mapController;
    // = await GoogleMapController.init(1,);

    Get.to(
      LocationPicker(
        // apiKey: "YOUR_GOOGLE_MAPS_API_KEY",
        apiKey: apiKey,
        initialPosition: LatLng(location.latitude, location.longitude),
        useCurrentLocation: false,
        selectInitialPosition: true,
        //usePlaceDetailSearch: true,
        onMapCreated: (controller) {
          mapController = controller;
        },
        onPlacePicked: (result) {
          onSelectLocation.call(
            result.geometry!.location.lat,
            result.geometry!.location.lng,
          )();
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
        selectedPlaceWidgetBuilder: (
          _,
          selectedPlace,
          state,
          isSearchBarFocused,
        ) {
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
            color: Colors.transparent,
            child:

            //  state == SearchingState.Searching
            //     ? Center(child: CircularProgressIndicator())
            //     :
            GFButton(
              type: GFButtonType.solid,
              shape: GFButtonShape.standard,
              color: GFColors.PRIMARY,
              // text: ChatL10S.add.tr,
              child: Text(
                BaseL10S.pickHere.tr,
                style: Get.textTheme.titleMedium,
              ),

              onPressed: () async {
                final devicePixelRatio =
                    Platform.isAndroid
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
      ),
    );

    // Navigator.push(
    //   Get.context!,
    //   MaterialPageRoute(
    //     builder: (context) {
    //       return PlacePicker(
    //         // apiKey: "YOUR_GOOGLE_MAPS_API_KEY",
    //         apiKey: apiKey,
    //         initialPosition: LatLng(_location!.latitude, _location.longitude),
    //         useCurrentLocation: false,
    //         selectInitialPosition: true,
    //         //usePlaceDetailSearch: true,
    //         onMapCreated: (controller) {
    //           mapController = controller;
    //         },
    //         onPlacePicked: (result) {
    //           onSelectLocation.call(result.geometry!.location.lat,
    //               result.geometry!.location.lng)();
    //           // addMessage(
    //           //     result.geometry!.location.lat.toString() +
    //           //         ";" +
    //           //         result.geometry!.location.lng.toString(),
    //           //     messageType: MessageType.location);
    //           // }
    //           // selectedPlace = result;
    //           Navigator.of(context).pop();
    //           // setState(() {});
    //         },
    //         //forceSearchOnZoomChanged: true,
    //         //automaticallyImplyAppBarLeading: false,
    //         //autocompleteLanguage: "ko",
    //         //region: 'au',
    //         //selectInitialPosition: true,
    //         selectedPlaceWidgetBuilder:
    //             (_, selectedPlace, state, isSearchBarFocused) {
    //           log("state: $state, isSearchBarFocused: $isSearchBarFocused");
    //           return
    //               // isSearchBarFocused
    //               //     ? Container()
    //               //     :
    //               FloatingCard(
    //             bottomPosition:
    //                 0.0, // MediaQuery.of(context) will cause rebuild. See MediaQuery document for the information.
    //             leftPosition: 0.0,
    //             rightPosition: 0.0,
    //             width: 500,
    //             borderRadius: BorderRadius.circular(12.0),
    //             child:
    //                 //  state == SearchingState.Searching
    //                 //     ? Center(child: CircularProgressIndicator())
    //                 //     :
    //                 TextButton(
    //               child: const Text("Pick Here"),
    //               onPressed: () async {
    //                 final devicePixelRatio = Platform.isAndroid
    //                     ? MediaQuery.of(context).devicePixelRatio
    //                     : 1.0;
    //                 var latLng = await mapController.getLatLng(
    //                   ScreenCoordinate(
    //                     x: (Get.width * devicePixelRatio) ~/ 2.0,
    //                     y: (Get.height * devicePixelRatio) ~/ 2.0,
    //                   ),
    //                 );
    //                 onSelectLocation.call(latLng.latitude, latLng.longitude);

    //                 // IMPORTANT: You MUST manage selectedPlace data yourself as using this build will not invoke onPlacePicker as
    //                 //            this will override default 'Select here' Button.
    //                 log("do something with [selectedPlace] data");
    //                 Navigator.of(context).pop();
    //               },
    //             ),
    //           );
    //         },
    //         // pinBuilder: (context, state) {
    //         //   if (state == PinState.Idle) {
    //         //     return Icon(Icons.favorite_border);
    //         //   } else {
    //         //     return Icon(Icons.favorite);
    //         //   }
    //         // },
    //       );
    //     },
    //   ),
    // );

    // LocationResult result = await showLocationPicker(
    //     context, "YOUR_GOOGLE_MAPS_API_KEY",
    //     initialCenter: LatLng(_locationData.latitude, _locationData.longitude));
    // if (result != null) {
    //   addMessage(
    //       result.latLng.latitude.toString() +
    //           ";" +
    //           result.latLng.longitude.toString(),
    //       messageType: MessageType.location);
    // }
    // print(result.latLng.toJson().toString());
    //

    // LocationResult result = await Navigator.of(context).push(
    //   MaterialPageRoute(
    //     builder: (context) => PlacePicker(
    //       // "YOUR_GOOGLE_MAPS_API_KEY",
    //       // "YOUR_GOOGLE_MAPS_API_KEY",
    //       "YOUR_GOOGLE_MAPS_API_KEY",
    //       displayLocation:
    //           LatLng(_locationData!.latitude!, _locationData!.longitude!),
    //     ),
    //   ),
    // );
    // if (result.latLng != null) {
    //   addMessage(
    //       result.latLng!.latitude.toString() +
    //           ";" +
    //           result.latLng!.longitude.toString(),
    //       messageType: MessageType.location);
    // }
    // print(result.latLng.toJson().toString());
  }

  // static Future<void> requestLocation(LatLng? _location, String apiKey,
  //     Function(double lat, double long) onSelectLocation) async {
  //   if (_location == null) {
  //     // Location location = Location();
  //     bool _serviceEnabled;
  //     PermissionStatus _permissionGranted;

  //     _serviceEnabled = await isGPSEnabled();
  //     if (!_serviceEnabled) {
  //       _serviceEnabled = await requestService();
  //       if (!_serviceEnabled) {
  //         return ;
  //       }
  //     }

  //     _permissionGranted = await location.hasPermission'();
  //     if (_permissionGranted == PermissionStatus.denied) {
  //       _permissionGranted = await location.requestPermission();
  //       if (_permissionGranted != PermissionStatus.granted) {
  //         return ;
  //       }
  //     }

  //     var innerLocation = await location.getLocation();
  //     _location = LatLng(innerLocation.latitude!, innerLocation.longitude!);
  //   }

  //   late GoogleMapController mapController;
  //   // = await GoogleMapController.init(1,);

  //   Get.to(PlacePicker(
  //     // apiKey: "YOUR_GOOGLE_MAPS_API_KEY",
  //     apiKey: apiKey,
  //     initialPosition: LatLng(_location.latitude, _location.longitude),
  //     useCurrentLocation: false,
  //     selectInitialPosition: true,
  //     //usePlaceDetailSearch: true,
  //     onMapCreated: (controller) {
  //       mapController = controller;
  //     },
  //     onPlacePicked: (result) {
  //       onSelectLocation.call(
  //           result.geometry!.location.lat, result.geometry!.location.lng)();
  //       // addMessage(
  //       //     result.geometry!.location.lat.toString() +
  //       //         ";" +
  //       //         result.geometry!.location.lng.toString(),
  //       //     messageType: MessageType.location);
  //       // }
  //       // selectedPlace = result;
  //       Get.back();
  //       // Navigator.of(context).pop();
  //       // setState(() {});
  //     },
  //     //forceSearchOnZoomChanged: true,
  //     //automaticallyImplyAppBarLeading: false,
  //     //autocompleteLanguage: "ko",
  //     //region: 'au',
  //     //selectInitialPosition: true,
  //     selectedPlaceWidgetBuilder:
  //         (_, selectedPlace, state, isSearchBarFocused) {
  //       log("state: $state, isSearchBarFocused: $isSearchBarFocused");
  //       return
  //           // isSearchBarFocused
  //           //     ? Container()
  //           //     :
  //           FloatingCard(
  //         bottomPosition:
  //             0.0, // MediaQuery.of(context) will cause rebuild. See MediaQuery document for the information.
  //         leftPosition: 0.0,
  //         rightPosition: 0.0,
  //         width: 500,
  //         borderRadius: BorderRadius.circular(12.0),
  //         child:
  //             //  state == SearchingState.Searching
  //             //     ? Center(child: CircularProgressIndicator())
  //             //     :
  //             TextButton(
  //           child: Text(
  //             BaseL10S.pickHere.tr,
  //             style: Get.textTheme.titleMedium,
  //           ),
  //           onPressed: () async {
  //             final devicePixelRatio = Platform.isAndroid
  //                 ? MediaQuery.of(Get.context!).devicePixelRatio
  //                 : 1.0;
  //             var latLng = await mapController.getLatLng(
  //               ScreenCoordinate(
  //                 x: (Get.width * devicePixelRatio) ~/ 2.0,
  //                 y: (Get.height * devicePixelRatio) ~/ 2.0,
  //               ),
  //             );
  //             onSelectLocation.call(latLng.latitude, latLng.longitude);

  //             // IMPORTANT: You MUST manage selectedPlace data yourself as using this build will not invoke onPlacePicker as
  //             //            this will override default 'Select here' Button.
  //             log("do something with [selectedPlace] data");
  //             Get.back();
  //           },
  //         ),
  //       );
  //     },
  //     // pinBuilder: (context, state) {
  //     //   if (state == PinState.Idle) {
  //     //     return Icon(Icons.favorite_border);
  //     //   } else {
  //     //     return Icon(Icons.favorite);
  //     //   }
  //     // },
  //   ));

  //   // Navigator.push(
  //   //   Get.context!,
  //   //   MaterialPageRoute(
  //   //     builder: (context) {
  //   //       return PlacePicker(
  //   //         // apiKey: "YOUR_GOOGLE_MAPS_API_KEY",
  //   //         apiKey: apiKey,
  //   //         initialPosition: LatLng(_location!.latitude, _location.longitude),
  //   //         useCurrentLocation: false,
  //   //         selectInitialPosition: true,
  //   //         //usePlaceDetailSearch: true,
  //   //         onMapCreated: (controller) {
  //   //           mapController = controller;
  //   //         },
  //   //         onPlacePicked: (result) {
  //   //           onSelectLocation.call(result.geometry!.location.lat,
  //   //               result.geometry!.location.lng)();
  //   //           // addMessage(
  //   //           //     result.geometry!.location.lat.toString() +
  //   //           //         ";" +
  //   //           //         result.geometry!.location.lng.toString(),
  //   //           //     messageType: MessageType.location);
  //   //           // }
  //   //           // selectedPlace = result;
  //   //           Navigator.of(context).pop();
  //   //           // setState(() {});
  //   //         },
  //   //         //forceSearchOnZoomChanged: true,
  //   //         //automaticallyImplyAppBarLeading: false,
  //   //         //autocompleteLanguage: "ko",
  //   //         //region: 'au',
  //   //         //selectInitialPosition: true,
  //   //         selectedPlaceWidgetBuilder:
  //   //             (_, selectedPlace, state, isSearchBarFocused) {
  //   //           log("state: $state, isSearchBarFocused: $isSearchBarFocused");
  //   //           return
  //   //               // isSearchBarFocused
  //   //               //     ? Container()
  //   //               //     :
  //   //               FloatingCard(
  //   //             bottomPosition:
  //   //                 0.0, // MediaQuery.of(context) will cause rebuild. See MediaQuery document for the information.
  //   //             leftPosition: 0.0,
  //   //             rightPosition: 0.0,
  //   //             width: 500,
  //   //             borderRadius: BorderRadius.circular(12.0),
  //   //             child:
  //   //                 //  state == SearchingState.Searching
  //   //                 //     ? Center(child: CircularProgressIndicator())
  //   //                 //     :
  //   //                 TextButton(
  //   //               child: const Text("Pick Here"),
  //   //               onPressed: () async {
  //   //                 final devicePixelRatio = Platform.isAndroid
  //   //                     ? MediaQuery.of(context).devicePixelRatio
  //   //                     : 1.0;
  //   //                 var latLng = await mapController.getLatLng(
  //   //                   ScreenCoordinate(
  //   //                     x: (Get.width * devicePixelRatio) ~/ 2.0,
  //   //                     y: (Get.height * devicePixelRatio) ~/ 2.0,
  //   //                   ),
  //   //                 );
  //   //                 onSelectLocation.call(latLng.latitude, latLng.longitude);

  //   //                 // IMPORTANT: You MUST manage selectedPlace data yourself as using this build will not invoke onPlacePicker as
  //   //                 //            this will override default 'Select here' Button.
  //   //                 log("do something with [selectedPlace] data");
  //   //                 Navigator.of(context).pop();
  //   //               },
  //   //             ),
  //   //           );
  //   //         },
  //   //         // pinBuilder: (context, state) {
  //   //         //   if (state == PinState.Idle) {
  //   //         //     return Icon(Icons.favorite_border);
  //   //         //   } else {
  //   //         //     return Icon(Icons.favorite);
  //   //         //   }
  //   //         // },
  //   //       );
  //   //     },
  //   //   ),
  //   // );

  //   // LocationResult result = await showLocationPicker(
  //   //     context, "YOUR_GOOGLE_MAPS_API_KEY",
  //   //     initialCenter: LatLng(_locationData.latitude, _locationData.longitude));
  //   // if (result != null) {
  //   //   addMessage(
  //   //       result.latLng.latitude.toString() +
  //   //           ";" +
  //   //           result.latLng.longitude.toString(),
  //   //       messageType: MessageType.location);
  //   // }
  //   // print(result.latLng.toJson().toString());
  //   //

  //   // LocationResult result = await Navigator.of(context).push(
  //   //   MaterialPageRoute(
  //   //     builder: (context) => PlacePicker(
  //   //       // "YOUR_GOOGLE_MAPS_API_KEY",
  //   //       // "YOUR_GOOGLE_MAPS_API_KEY",
  //   //       "YOUR_GOOGLE_MAPS_API_KEY",
  //   //       displayLocation:
  //   //           LatLng(_locationData!.latitude!, _locationData!.longitude!),
  //   //     ),
  //   //   ),
  //   // );
  //   // if (result.latLng != null) {
  //   //   addMessage(
  //   //       result.latLng!.latitude.toString() +
  //   //           ";" +
  //   //           result.latLng!.longitude.toString(),
  //   //       messageType: MessageType.location);
  //   // }
  //   // print(result.latLng.toJson().toString());
  // }
}
