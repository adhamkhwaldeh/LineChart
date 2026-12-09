// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_map_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationMapModel<T> _$LocationMapModelFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => LocationMapModel<T>(
  id: fromJsonT(json['id']),
  payload: json['payload'],
  label: json['label'],
  location: json['location'] == null
      ? null
      : LocationModel.fromJson(json['location'] as Map<String, dynamic>),
  locations: json['locations'] == null
      ? null
      : LocationsModel.fromJson(json['locations'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LocationMapModelToJson<T>(
  LocationMapModel<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'id': toJsonT(instance.id),
  'payload': instance.payload,
  'label': instance.label,
  'location': instance.location,
  'locations': instance.locations,
};
