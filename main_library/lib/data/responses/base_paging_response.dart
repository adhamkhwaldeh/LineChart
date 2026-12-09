import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/responses/base_error_response.dart';
import 'package:main_library/data/responses/base_response.dart';

part 'base_paging_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BasePagingResponse<T> extends BaseResponse<List<T>> {
  final int pageCount;
  final int pageSize;
  final int page;
  final int total;

  BasePagingResponse(
    super.errors,
    super.data,
    super.status,
    super.statusCode,
    super.returnMessage,
    this.pageCount,
    this.pageSize,
    this.page,
    this.total,
  );

  factory BasePagingResponse.fromJson(
          Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$BasePagingResponseFromJson<T>(json, fromJsonT);

  // 8
  // @override
  // Map<String, dynamic> toPageJson(Object Function(T value) toJsonT) {
  //   // TODO: implement toJson
  //   return _$BasePagingResponseToPageJson<T>(this, toJsonT);
  // }
}
