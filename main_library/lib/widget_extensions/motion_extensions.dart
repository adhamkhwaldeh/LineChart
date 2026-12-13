import 'package:flutter/widgets.dart';
import 'package:main_library/widget_3parties/motion_widget/motion_widget.dart';

extension MotionExtensions on Widget {
  /// Gives 0 padding from all sides.
  MotionElement motion(
    Interval interval, {
    double displacement = 100.0,
    MotionMode mode = MotionMode.TRANSLATE_FADE,
    MotionOrientation orientation = MotionOrientation.UP,
  }) =>
      MotionElement(
        interval: interval,
        displacement: displacement,
        mode: mode,
        orientation: orientation,
        child: this,
      );
}
