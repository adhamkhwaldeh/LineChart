import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';

mixin FilterDataInterface on ChangeNotifier {
  @JsonKey(includeFromJson: false, includeToJson: false)
  int numberOfChanges = 0;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool softChanges = false;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool forceChange = false;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isDirty = false;

  bool hasChanges() {
    return numberOfChanges > 0;
  }

  void resetChanges() {
    numberOfChanges = 0;
    softChanges = false;
    forceChange = false;
    isDirty = false;
  }

  void softUpdate() {
    numberOfChanges++;
    softChanges = true;
    forceChange = false;
    notifyListeners();
  }

  void updateChanges() {
    numberOfChanges++;
    softChanges = false;
    forceChange = true;
    notifyListeners();
  }
}
