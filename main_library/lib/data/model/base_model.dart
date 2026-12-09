// 1
import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/model/base_identifiable_model.dart';
// 2
part 'base_model.g.dart';

// 3
@JsonSerializable()
class BaseModel<T> extends BaseIdentifiableModel<T>  {
  //with ChangeNotifier {
  String? createdOn = "";
  String? createdBy = "";
  String? updatedOn = "";
  String? updatedBy = "";

  BaseModel.initial(super.id);
  // 6
  BaseModel({
    required T id,
    this.createdOn,
    this.createdBy,
    this.updatedOn,
    this.updatedBy,
  }) : super(id);

  // 7
  factory BaseModel.fromJson(Map<String, dynamic> json) =>
      _$BaseModelFromJson<T>(json);

  // 8
  @override
  Map<String, dynamic> toJson() => _$BaseModelToJson<T>(this);
}
