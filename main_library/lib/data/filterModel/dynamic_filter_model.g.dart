// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dynamic_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DynamicFilterModel _$DynamicFilterModelFromJson(Map<String, dynamic> json) =>
    DynamicFilterModel(
      dataName: json['dataName'] as String,
      operator: json['operator'] as String?,
      value: json['value'],
      logic: json['logic'] as String?,
      namePropertyOfCollection: json['namePropertyOfCollection'] as String?,
      namePropertyOfCollectionList:
          (json['namePropertyOfCollectionList'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
      operatorList: (json['operatorList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      valueList: json['valueList'] as List<dynamic>?,
      innerLogicList: (json['innerLogicList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      radius: (json['radius'] as num?)?.toDouble(),
      isMultiPoint: json['isMultiPoint'] as bool?,
      typeOfArray: json['typeOfArray'] as String?,
      isLongArray: json['isLongArray'] as bool?,
      isItRealDynamic: json['isItRealDynamic'] as bool? ?? true,
    );

Map<String, dynamic> _$DynamicFilterModelToJson(DynamicFilterModel instance) =>
    <String, dynamic>{
      'dataName': instance.dataName,
      'operator': ?instance.operator,
      'value': ?instance.value,
      'logic': ?instance.logic,
      'namePropertyOfCollection': ?instance.namePropertyOfCollection,
      'operatorList': ?instance.operatorList,
      'valueList': ?instance.valueList,
      'innerLogicList': ?instance.innerLogicList,
      'namePropertyOfCollectionList': ?instance.namePropertyOfCollectionList,
      'longitude': ?instance.longitude,
      'latitude': ?instance.latitude,
      'radius': ?instance.radius,
      'isMultiPoint': ?instance.isMultiPoint,
      'typeOfArray': ?instance.typeOfArray,
      'isLongArray': ?instance.isLongArray,
      'isItRealDynamic': instance.isItRealDynamic,
    };
