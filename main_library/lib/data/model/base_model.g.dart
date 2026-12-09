// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseModel<T> _$BaseModelFromJson<T>(Map<String, dynamic> json) => BaseModel<T>(
  id: ConverterIdentifiable<T>().fromJson(json['id'] as Object),
  createdOn: json['createdOn'] as String?,
  createdBy: json['createdBy'] as String?,
  updatedOn: json['updatedOn'] as String?,
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$BaseModelToJson<T>(BaseModel<T> instance) =>
    <String, dynamic>{
      'id': ConverterIdentifiable<T>().toJson(instance.id),
      'createdOn': instance.createdOn,
      'createdBy': instance.createdBy,
      'updatedOn': instance.updatedOn,
      'updatedBy': instance.updatedBy,
    };
