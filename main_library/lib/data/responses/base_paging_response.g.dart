// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_paging_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BasePagingResponse<T> _$BasePagingResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => BasePagingResponse<T>(
  (json['errors'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  (json['data'] as List<dynamic>?)?.map(fromJsonT).toList(),
  json['status'] as bool,
  (json['statusCode'] as num?)?.toInt(),
  (json['returnMessage'] as List<dynamic>?)?.map((e) => e as String).toList(),
  (json['pageCount'] as num).toInt(),
  (json['pageSize'] as num).toInt(),
  (json['page'] as num).toInt(),
  (json['total'] as num).toInt(),
);

Map<String, dynamic> _$BasePagingResponseToJson<T>(
  BasePagingResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'errors': instance.errors,
  'data': instance.data?.map(toJsonT).toList(),
  'status': instance.status,
  'statusCode': instance.statusCode,
  'returnMessage': instance.returnMessage,
  'pageCount': instance.pageCount,
  'pageSize': instance.pageSize,
  'page': instance.page,
  'total': instance.total,
};
