import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:get_x_master/get_x_master.dart' show Card, Get, GetNavigation;
import 'package:material_ui/material_ui.dart' show Theme, kThemeChangeDuration;

extension WidgetsExtension on Widget {
  /// Controls visibility and optionally preserves layout space.
  Widget hide({Key? key, bool isVisible = false, bool maintainSize = false}) =>
      Visibility(
        key: key,
        visible: isVisible,
        maintainSize: maintainSize,
        maintainAnimation: maintainSize,
        maintainState: maintainSize,
        child: this,
      );

  /// Constrains this widget to the given width.
  Widget w(double width, {Key? key}) =>
      SizedBox(key: key, width: width, child: this);

  /// Constrains this widget to the given height.
  Widget h(double height, {Key? key}) =>
      SizedBox(key: key, height: height, child: this);

  /// Wraps this widget in a vertical scroll view.
  Widget scrollVertical({
    Key? key,
    ScrollController? controller,
    ScrollPhysics? physics,
    EdgeInsetsGeometry? padding,
  }) => SingleChildScrollView(
    key: key,
    controller: controller,
    physics: physics,
    padding: padding,
    child: this,
  );

  /// Wraps this widget in a horizontal scroll view.
  Widget scrollHorizontal({
    Key? key,
    ScrollController? controller,
    ScrollPhysics? physics,
    EdgeInsetsGeometry? padding,
  }) => SingleChildScrollView(
    key: key,
    scrollDirection: Axis.horizontal,
    controller: controller,
    physics: physics,
    padding: padding,
    child: this,
  );

  /// Sizes this widget to the given width-to-height ratio.
  AspectRatio aspectRatio(double ratio) =>
      AspectRatio(aspectRatio: ratio, child: this);

  /// Aligns this widget to the top left.
  Align objectTopLeft({Key? key, double? heightFactor, double? widthFactor}) =>
      Align(
        key: key,
        alignment: Alignment.topLeft,
        heightFactor: heightFactor,
        widthFactor: widthFactor,
        child: this,
      );

  /// Aligns this widget to the center of the left edge.
  Align objectCenterLeft({
    Key? key,
    double? heightFactor,
    double? widthFactor,
  }) => Align(
    key: key,
    alignment: Alignment.centerLeft,
    heightFactor: heightFactor,
    widthFactor: widthFactor,
    child: this,
  );

  /// Aligns this widget to the center of the top edge.
  Align objectTopCenter({
    Key? key,
    double? heightFactor,
    double? widthFactor,
  }) => Align(
    key: key,
    alignment: Alignment.topCenter,
    heightFactor: heightFactor,
    widthFactor: widthFactor,
    child: this,
  );

  /// Sets the width to the current media size.
  Widget wFull(BuildContext context, {Key? key}) =>
      w(MediaQuery.sizeOf(context).width, key: key);

  /// Flips this widget vertically around its top edge.
  Widget flipVertical({Key? key}) =>
      Transform(key: key, transform: Matrix4.rotationX(math.pi), child: this);

  /// Lets this widget share space in a flex layout.
  Flexible flexible({Key? key, int flex = 1}) =>
      Flexible(key: key, flex: flex, child: this);

  /// Clips this widget to a rectangle with uniformly rounded corners.
  ClipRRect cornerRadius(double radius) =>
      ClipRRect(borderRadius: BorderRadius.circular(radius), child: this);

  /// Places this widget inside a pill-shaped background.
  Widget capsule({
    Key? key,
    Color? backgroundColor,
    double? width,
    double? height,
    BoxBorder? border,
    BoxDecoration? customDecoration,
    DecorationImage? backgroundImage,
    BlendMode? blendMode,
    Gradient? gradient,
    List<BoxShadow>? shadows,
  }) => Builder(
    key: key,
    builder: (context) {
      final shortestSide = MediaQuery.sizeOf(context).shortestSide;
      final theme = Theme.of(context);
      return AnimatedContainer(
        width: width ?? shortestSide,
        height: height ?? shortestSide / 4,
        duration: kThemeChangeDuration,
        decoration:
            customDecoration ??
            BoxDecoration(
              color:
                  backgroundColor ??
                  (theme.brightness == Brightness.dark
                      ? theme.primaryColorLight
                      : theme.primaryColorDark),
              border: border,
              borderRadius: BorderRadius.circular(shortestSide / 2),
              image: backgroundImage,
              backgroundBlendMode: blendMode,
              gradient: gradient,
              boxShadow: shadows,
            ),
        child: this,
      );
    },
  );

  Widget cardMaker() {
    return Card(
      elevation: 0,
      color: Get.theme.secondaryHeaderColor,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      child: this,
    );
  }

  /// Constrains this widget to the given width and height.
  Widget wh(double width, double height, {Key? key}) =>
      SizedBox(key: key, width: width, height: height, child: this);

  /// Makes any widget clickable with tap handling and a click cursor on pointer devices.
  Widget onTap(
    VoidCallback? onTap, {
    HitTestBehavior behavior = HitTestBehavior.deferToChild,
  }) => MouseRegion(
    cursor: SystemMouseCursors.click,
    child: GestureDetector(behavior: behavior, onTap: onTap, child: this),
  );

  Widget safeArea({
    Key? key,
    bool left = true,
    bool top = true,
    bool right = true,
    bool bottom = true,
    EdgeInsets minimum = EdgeInsets.zero,
    bool maintainBottomViewPadding = false,
  }) {
    return SafeArea(
      key: key,
      left: left,
      top: top,
      right: right,
      bottom: bottom,
      minimum: minimum,
      maintainBottomViewPadding: maintainBottomViewPadding,
      child: this,
    );
  }
}
