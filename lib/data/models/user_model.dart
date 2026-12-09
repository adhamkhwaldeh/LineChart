import 'package:enpal_assignment/data/enums/gender.dart';
import 'package:enpal_assignment/data/enums/status.dart';

// 1
import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/model/base_model.dart';

// 2
part 'user_model.g.dart';

// 3
@JsonSerializable()
class UserModel extends BaseModel<String> {
  String name;
  Gender gender;
  Status status;
  List<double>? statistics;
  UserModel({
    super.id = "",
    this.name = "",
    this.gender = Gender.male,
    this.status = Status.active,
    this.statistics = const [],
  });

  // 7
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  // 8
  @override
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
