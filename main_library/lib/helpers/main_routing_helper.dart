import 'package:get_x_master/get_x_master.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:main_library/components/map/map_view_component.dart';

class MainRoutingHelper {
  static void startMapViewComponent(LatLng latLng) =>
      Get.to(() => MapViewComponent(latLng));
}
