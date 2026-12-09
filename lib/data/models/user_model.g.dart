// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) =>
    UserModel(
        id: json['id'] as String? ?? "",
        name: json['name'] as String? ?? "",
        gender:
            $enumDecodeNullable(_$GenderEnumMap, json['gender']) ?? Gender.male,
        status:
            $enumDecodeNullable(_$StatusEnumMap, json['status']) ??
            Status.active,
        statistics:
            (json['statistics'] as List<dynamic>?)
                ?.map((e) => (e as num).toDouble())
                .toList() ??
            const [],
      )
      ..createdOn = json['createdOn'] as String?
      ..createdBy = json['createdBy'] as String?
      ..updatedOn = json['updatedOn'] as String?
      ..updatedBy = json['updatedBy'] as String?;

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'createdOn': instance.createdOn,
  'createdBy': instance.createdBy,
  'updatedOn': instance.updatedOn,
  'updatedBy': instance.updatedBy,
  'name': instance.name,
  'gender': _$GenderEnumMap[instance.gender]!,
  'status': _$StatusEnumMap[instance.status]!,
  'statistics': instance.statistics,
};

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.other: 'other',
};

const _$StatusEnumMap = {Status.active: 'active', Status.inactive: 'inactive'};
