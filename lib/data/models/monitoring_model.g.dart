// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monitoring_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonitoringModel _$MonitoringModelFromJson(Map<String, dynamic> json) =>
    MonitoringModel(
        timestamp: json['timestamp'] as String,
        value: json['value'] as num,
      )
      ..id = (json['id'] as num?)?.toInt()
      ..createdOn = json['createdOn'] as String?
      ..createdBy = json['createdBy'] as String?
      ..updatedOn = json['updatedOn'] as String?
      ..updatedBy = json['updatedBy'] as String?;

Map<String, dynamic> _$MonitoringModelToJson(MonitoringModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdOn': instance.createdOn,
      'createdBy': instance.createdBy,
      'updatedOn': instance.updatedOn,
      'updatedBy': instance.updatedBy,
      'timestamp': instance.timestamp,
      'value': instance.value,
    };
