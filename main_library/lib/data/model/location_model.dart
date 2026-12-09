// 1
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:json_annotation/json_annotation.dart';
// 2
part 'location_model.g.dart';

// 3
@JsonSerializable()
class LocationModel {
  double longitude = 0.0;
  double latitude = 0.0;
  double radius = 0.0;
  double? zoom = 0.0;

  LocationModel.initial();

  LocationModel.initialLatLng(LatLng latLng) {
    longitude = latLng.longitude;
    latitude = latLng.latitude;
  }

  // 6
  LocationModel({
    required this.longitude,
    required this.latitude,
    required this.radius,
    required this.zoom,
  });

  // 7
  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);
  // 8
  Map<String, dynamic> toJson() => _$LocationModelToJson(this);

  LatLng? get latLng {
    try {
      return LatLng(latitude, longitude);
    } catch (e) {
      return null;
    }
  }

  String get radiusString {
    return radius.toStringAsFixed(1);
  }

  String get latitudeString {
    return latitude.toStringAsFixed(5);
  }

  String get longitudeString {
    return longitude.toStringAsFixed(5);
  }
}
