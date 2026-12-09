import 'dart:ui';
import 'package:main_library/data/filterModel/column_model.dart';

class DynamicFilterChipsModel extends ColumnModel {
  final dynamic value;
  final String displayName;
  final String? namePropertyOfCollection;

  final Color? color;
  final bool deletable;

  //6
  DynamicFilterChipsModel({
    required super.dataName,

    required this.value,
    required this.displayName,
    this.namePropertyOfCollection,

    this.color,
    this.deletable = false,
  });
}
