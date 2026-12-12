// ignore_for_file: constant_identifier_names

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

// class Motion<T extends Flex> extends StatefulWidget {
//   final List<Widget> children;
//   final int durationMs;
//   final bool isAutomatic, shouldRepeat;
//   late AnimationController motionController;
//   final MotionExitConfigurations? exitConfigurations; //optional

//   final Key? key;
//   final MainAxisAlignment mainAxisAlignment;
//   final MainAxisSize mainAxisSize;
//   final CrossAxisAlignment crossAxisAlignment;
//   final TextDirection? textDirection;
//   final VerticalDirection verticalDirection;
//   final TextBaseline? textBaseline;

//   Motion({
//     this.key,
//     required this.children,
//     this.durationMs = 1000,
//     this.isAutomatic = true,
//     this.shouldRepeat = false,
//     this.exitConfigurations, // optional
//     this.mainAxisAlignment = MainAxisAlignment.start,
//     this.mainAxisSize = MainAxisSize.max,
//     this.crossAxisAlignment = CrossAxisAlignment.center,
//     this.textDirection,
//     this.verticalDirection = VerticalDirection.down,
//     this.textBaseline,
//   }) {
//     if (T != Row && T != Column) {
//       throw FlutterError(
//           "Motion widget can be of type Row or Column. $T is not allowed");
//     }
//   }

//   @override
//   _MotionState<T> createState() => _MotionState<T>();
// }

// class _MotionState<T extends Flex> extends State<Motion<T>>
//     with TickerProviderStateMixin {
//   List<Widget> processedChildren = []; //List();

//   @override
//   void initState() {
//     super.initState();

//     widget.exitConfigurations?.controller = AnimationController(
//         vsync: this,
//         duration:
//             Duration(milliseconds: widget.exitConfigurations!.durationMs));

//     widget.motionController = AnimationController(
//         vsync: this, duration: Duration(milliseconds: widget.durationMs));

//     processChildren();

//     if (widget.isAutomatic) {
//       if (widget.shouldRepeat)
//         widget.motionController.repeat(reverse: true);
//       else
//         widget.motionController.forward();
//     }
//   }

//   void processChildren() {
//     widget.children.forEach((child) {
//       if (child is MotionElement)
//         processedChildren.add(getMotionBuilder(child, widget.motionController));
//       else
//         processedChildren.add(child);
//     });
//   }

//   Widget getMotionBuilder(
//     MotionElement child,
//     AnimationController animCont, {
//     bool isExit = false,
//   }) {
//     Animation transAnim;

//     Widget builder;
//     switch (child.mode) {
//       case MotionMode.TRANSLATE_FADE:
//         transAnim = getTransAnim(child, animCont, isExit);
//         builder = FadeTransition(
//           opacity: getOpacAnim(child, animCont, isExit),
//           child: AnimatedBuilder(
//               animation: transAnim,
//               builder: (_, __) {
//                 return Transform.translate(
//                   offset: getTransOffset(
//                       child.orientation, transAnim.value, isExit),
//                   child: child.child,
//                 );
//               }),
//         );
//         break;
//       case MotionMode.FADE:
//         builder = FadeTransition(
//           opacity: getOpacAnim(child, animCont, isExit),
//           child: child.child,
//         );
//         break;
//       default:
//         transAnim = getTransAnim(child, animCont, isExit);
//         builder = AnimatedBuilder(
//             animation: transAnim,
//             builder: (_, __) {
//               return Transform.translate(
//                 offset:
//                     getTransOffset(child.orientation, transAnim.value, isExit),
//                 child: child.child,
//               );
//             });
//     }
//     return builder;
//   }

//   Animation getTransAnim(
//       MotionElement child, AnimationController animCont, bool isExit) {
//     return (isExit
//             ? Tween(begin: 0.0, end: child.displacement)
//             : Tween(begin: child.displacement, end: 0.0))
//         .animate(CurvedAnimation(curve: child.interval, parent: animCont));
//   }

//   Animation<double> getOpacAnim(
//     MotionElement child,
//     AnimationController animCont,
//     bool isExit,
//   ) {
//     return (isExit ? Tween(begin: 1.0, end: 0.0) : Tween(begin: 0.0, end: 1.0))
//         .animate(CurvedAnimation(curve: child.interval, parent: animCont));
//   }

//   Offset getTransOffset(
//       MotionOrientation orientation, double animValue, bool isExit) {
//     switch (orientation) {
//       case MotionOrientation.UP:
//         return Offset(0.0, (isExit ? -1 : 1) * animValue);
//         break;
//       case MotionOrientation.DOWN:
//         return Offset(0.0, (isExit ? 1 : -1) * animValue);
//         break;
//       case MotionOrientation.LEFT:
//         return Offset((isExit ? -1 : 1) * animValue, 0.0);
//         break;
//       default:
//         return Offset((isExit ? 1 : -1) * animValue, 0.0);
//     }
//   }

//   @override
//   void dispose() {
//     widget.motionController?.dispose();
//     widget.exitConfigurations?.controller?.dispose();

//     super.dispose();
//   }

//   Widget getBaseWidget() {
//     return T == Row
//         ? Row(
//             key: widget.key,
//             mainAxisAlignment: widget.mainAxisAlignment,
//             mainAxisSize: widget.mainAxisSize,
//             crossAxisAlignment: widget.crossAxisAlignment,
//             textBaseline: widget.textBaseline,
//             textDirection: widget.textDirection,
//             verticalDirection: widget.verticalDirection,
//             children: processedChildren)
//         : Column(
//             key: widget.key,
//             mainAxisAlignment: widget.mainAxisAlignment,
//             mainAxisSize: widget.mainAxisSize,
//             crossAxisAlignment: widget.crossAxisAlignment,
//             textBaseline: widget.textBaseline,
//             textDirection: widget.textDirection,
//             verticalDirection: widget.verticalDirection,
//             children: processedChildren);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return widget.exitConfigurations == null
//         ? getBaseWidget()
//         : getMotionBuilder(
//             MotionElement(
//               displacement: widget.exitConfigurations!.displacement,
//               mode: widget.exitConfigurations!.mode,
//               orientation: widget.exitConfigurations!.orientation,
//               child: getBaseWidget(),
//             ),
//             widget.exitConfigurations!.controller,
//             isExit: true,
//           );
//   }
// }
//
@immutable
class Motion<T extends Flex> extends HookWidget {
  final List<Widget> children;
  final int durationMs;
  final bool isAutomatic, shouldRepeat;
  late AnimationController motionController;
  final MotionExitConfigurations? exitConfigurations; //optional

  final MainAxisAlignment mainAxisAlignment;
  final MainAxisSize mainAxisSize;
  final CrossAxisAlignment crossAxisAlignment;
  final TextDirection? textDirection;
  final VerticalDirection verticalDirection;
  final TextBaseline? textBaseline;

  Motion({
    super.key,
    required this.children,
    this.durationMs = 1000,
    this.isAutomatic = true,
    this.shouldRepeat = false,
    this.exitConfigurations, // optional
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.textDirection,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
  }) {
    if (T != Row && T != Column) {
      throw FlutterError(
          "Motion widget can be of type Row or Column. $T is not allowed");
    }
  }

  List<Widget> processedChildren = []; //List();

  @override
  Widget build(BuildContext context) {
    exitConfigurations?.controller = useAnimationController(
        duration: Duration(milliseconds: exitConfigurations!.durationMs));

    motionController =
        useAnimationController(duration: Duration(milliseconds: durationMs));

    processChildren();

    useEffect(() {
      if (isAutomatic) {
        if (shouldRepeat) {
          motionController.repeat(reverse: true);
        } else {
          motionController.forward();
        }
      }
      return () {};
    }, []);

    return exitConfigurations == null
        ? getBaseWidget()
        : getMotionBuilder(
            MotionElement(
              displacement: exitConfigurations!.displacement,
              mode: exitConfigurations!.mode,
              orientation: exitConfigurations!.orientation,
              child: getBaseWidget(),
            ),
            exitConfigurations!.controller,
            isExit: true,
          );
  }

  void processChildren() {
    for (var child in children) {
      if (child is MotionElement) {
        processedChildren.add(getMotionBuilder(child, motionController));
      } else {
        processedChildren.add(child);
      }
    }
  }

  Widget getMotionBuilder(
    MotionElement child,
    AnimationController animCont, {
    bool isExit = false,
  }) {
    Animation transAnim;

    Widget builder;
    switch (child.mode) {
      case MotionMode.TRANSLATE_FADE:
        transAnim = getTransAnim(child, animCont, isExit);
        builder = FadeTransition(
          opacity: getOpacAnim(child, animCont, isExit),
          child: AnimatedBuilder(
              animation: transAnim,
              builder: (_, _) {
                return Transform.translate(
                  offset: getTransOffset(
                      child.orientation, transAnim.value, isExit),
                  child: child.child,
                );
              }),
        );
        break;
      case MotionMode.FADE:
        builder = FadeTransition(
          opacity: getOpacAnim(child, animCont, isExit),
          child: child.child,
        );
        break;
      default:
        transAnim = getTransAnim(child, animCont, isExit);
        builder = AnimatedBuilder(
            animation: transAnim,
            builder: (_, _) {
              return Transform.translate(
                offset:
                    getTransOffset(child.orientation, transAnim.value, isExit),
                child: child.child,
              );
            });
    }
    return builder;
  }

  Animation getTransAnim(
      MotionElement child, AnimationController animCont, bool isExit) {
    return (isExit
            ? Tween(begin: 0.0, end: child.displacement)
            : Tween(begin: child.displacement, end: 0.0))
        .animate(CurvedAnimation(curve: child.interval, parent: animCont));
  }

  Animation<double> getOpacAnim(
    MotionElement child,
    AnimationController animCont,
    bool isExit,
  ) {
    return (isExit ? Tween(begin: 1.0, end: 0.0) : Tween(begin: 0.0, end: 1.0))
        .animate(CurvedAnimation(curve: child.interval, parent: animCont));
  }

  Offset getTransOffset(
      MotionOrientation orientation, double animValue, bool isExit) {
    switch (orientation) {
      case MotionOrientation.UP:
        return Offset(0.0, (isExit ? -1 : 1) * animValue);
      case MotionOrientation.DOWN:
        return Offset(0.0, (isExit ? 1 : -1) * animValue);
      case MotionOrientation.LEFT:
        return Offset((isExit ? -1 : 1) * animValue, 0.0);
      default:
        return Offset((isExit ? 1 : -1) * animValue, 0.0);
    }
  }

  Widget getBaseWidget() {
    return T == Row
        ? Row(
            key: key,
            mainAxisAlignment: mainAxisAlignment,
            mainAxisSize: mainAxisSize,
            crossAxisAlignment: crossAxisAlignment,
            textBaseline: textBaseline,
            textDirection: textDirection,
            verticalDirection: verticalDirection,
            children: processedChildren)
        : Column(
            key: key,
            mainAxisAlignment: mainAxisAlignment,
            mainAxisSize: mainAxisSize,
            crossAxisAlignment: crossAxisAlignment,
            textBaseline: textBaseline,
            textDirection: textDirection,
            verticalDirection: verticalDirection,
            children: processedChildren);
  }
}

//A wrapper class for a child element to perform transitions
class MotionElement extends Widget {
  final Widget child;
  final double displacement;
  final MotionOrientation orientation;
  final Interval interval;

  // final Function(MotionState) controller;
  final MotionMode mode;

  //todo : controller

  const MotionElement({
    super.key,
    required this.child,
    this.displacement = 100.0,
    this.mode = MotionMode.TRANSLATE_FADE,
    this.orientation = MotionOrientation.UP,
    this.interval = const Interval(0.0, 1.0),
    // this.controller
  });

  @override
  Element createElement() {
    return child.createElement();
  }
}

///A class to bundle exit configurations
class MotionExitConfigurations {
  final int durationMs;
  late AnimationController controller;
  final MotionOrientation orientation;
  final double displacement;
  final MotionMode mode;

  MotionExitConfigurations({
    this.mode = MotionMode.TRANSLATE_FADE,
    this.durationMs = 1000,
    this.displacement = 100,
    this.orientation = MotionOrientation.UP,
  });
}

//enum MotionState { STARTED, ENDED }

/// Motion orientation modes
enum MotionOrientation { LEFT, RIGHT, UP, DOWN }

/// Motion transition modes
enum MotionMode { TRANSLATE, FADE, TRANSLATE_FADE }
