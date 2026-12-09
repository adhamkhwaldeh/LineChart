// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseResponse<T> _$BaseResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => BaseResponse<T>(
  (json['errors'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  _$nullableGenericFromJson(json['data'], fromJsonT),
  json['status'] as bool,
  (json['statusCode'] as num?)?.toInt(),
  (json['returnMessage'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$BaseResponseToJson<T>(
  BaseResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'errors': instance.errors,
  'data': _$nullableGenericToJson(instance.data, toJsonT),
  'status': instance.status,
  'statusCode': instance.statusCode,
  'returnMessage': instance.returnMessage,
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);
