import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/responses/base_error_response.dart';

part 'base_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  //final BaseErrorResponse? errors;

  final Map<String, String>? errors;

  final T? data;

  final bool status;

  final int? statusCode;

  final List<String>? returnMessage;

  BaseResponse(
    this.errors,
    this.data,
    this.status,
    this.statusCode,
    this.returnMessage,
  );

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BaseResponseFromJson<T>(json, fromJsonT);

  // 8
  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$BaseResponseToJson<T>(this, toJsonT);
}
