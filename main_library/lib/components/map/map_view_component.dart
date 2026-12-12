import 'dart:collection';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:main_library/widgets/custom_app_bar.dart';
import 'package:main_library/get_localization/base_l10s.dart';

class MapViewComponent extends StatelessWidget {
  final LatLng latLng;
  const MapViewComponent(this.latLng, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: BaseL10S.mapViewer.tr,
      ),
      body: GoogleMap(
        mapType: MapType.normal,
        initialCameraPosition: CameraPosition(
          target: latLng,
          zoom: 18.00,
        ),
        markers: HashSet<Marker>()
          ..add(
            Marker(
              markerId: const MarkerId("1"),
              position: latLng,
            ),
          ),
        zoomControlsEnabled: true,
        zoomGesturesEnabled: true,
        myLocationEnabled: true,
        trafficEnabled: true,
        buildingsEnabled: true,
        onMapCreated: (GoogleMapController controller) {
          // _controller.complete(controller);
        },
      ),
    );
  }
}
