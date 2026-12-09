import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:location/location.dart';
import 'package:main_library/helpers/location_helper.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fetch_location_provider.g.dart';

@riverpod
Future<LocationData?> fetchLocation(Ref ref) async {
  final response = await LocationHelper.requestCurrentLocation();
  return response;
}
