// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_identifiable_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseIdentifiableModel<T> _$BaseIdentifiableModelFromJson<T>(
  Map<String, dynamic> json,
) => BaseIdentifiableModel<T>(
  ConverterIdentifiable<T>().fromJson(json['id'] as Object),
);

Map<String, dynamic> _$BaseIdentifiableModelToJson<T>(
  BaseIdentifiableModel<T> instance,
) => <String, dynamic>{'id': ConverterIdentifiable<T>().toJson(instance.id)};
