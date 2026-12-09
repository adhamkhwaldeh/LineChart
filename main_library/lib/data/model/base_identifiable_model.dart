// 1
import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/interfaces/filter_data_interface.dart';

// 2
part 'base_identifiable_model.g.dart';

Type typeOf<T>() => T;

@JsonSerializable()
class BaseIdentifiableModel<T> extends ChangeNotifier with FilterDataInterface {
  @ConverterIdentifiable()
  T id;

  BaseIdentifiableModel(this.id);

  // 7
  factory BaseIdentifiableModel.fromJson(Map<String, dynamic> json) =>
      _$BaseIdentifiableModelFromJson<T>(json);

  // 8
  Map<String, dynamic> toJson() => _$BaseIdentifiableModelToJson<T>(this);
}

class ConverterIdentifiable<T> implements JsonConverter<T, Object> {
  const ConverterIdentifiable();

  @override
  T fromJson(Object json) {
    if (T == typeOf<int>()) {
      return json as T;
    } else if (T == typeOf<String>()) {
      return json as T;
    }
    return json as T;
  }

  @override
  Object toJson(T object) {
    // This will only work if `object` is a native JSON type:
    //   num, String, bool, null, etc
    // Or if it has a `toJson()` function`.
    return object as Object;
  }
}
