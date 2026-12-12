// part of  'package:flutter_hooks/src/hooks.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_map_animations/flutter_map_animations.dart';
import 'package:main_library/extensions/hooks/UseTickerProvider.dart';
// import 'package:flutter_hooks/src/hooks.dart';

AnimatedMapController useAnimationMapController({
  Duration? duration,
  Duration? reverseDuration,
  String? debugLabel,
  double initialValue = 0,
  double lowerBound = 0,
  double upperBound = 1,
  TickerProvider? vsync,
  AnimationBehavior animationBehavior = AnimationBehavior.normal,
  List<Object?>? keys,
}) {
  // vsync ??= useSingleTickerProvider(keys: keys);
  vsync ??= useTickerProvider(keys: keys);

  return use(
    _AnimatedMapControllerHook(
      duration: duration,
      reverseDuration: reverseDuration,
      debugLabel: debugLabel,
      initialValue: initialValue,
      lowerBound: lowerBound,
      upperBound: upperBound,
      vsync: vsync,
      animationBehavior: animationBehavior,
      keys: keys,
    ),
  );
}

class _AnimatedMapControllerHook extends Hook<AnimatedMapController> {
  const _AnimatedMapControllerHook({
    this.duration,
    this.reverseDuration,
    this.debugLabel,
    required this.initialValue,
    required this.lowerBound,
    required this.upperBound,
    required this.vsync,
    required this.animationBehavior,
    super.keys,
  });

  final Duration? duration;
  final Duration? reverseDuration;
  final String? debugLabel;
  final double initialValue;
  final double lowerBound;
  final double upperBound;
  final TickerProvider vsync;
  final AnimationBehavior animationBehavior;

  @override
  _AnimatedMapControllerHookState createState() =>
      _AnimatedMapControllerHookState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty('duration', duration));
    properties.add(DiagnosticsProperty('reverseDuration', reverseDuration));
  }
}

class _AnimatedMapControllerHookState
    extends HookState<AnimatedMapController, _AnimatedMapControllerHook> {
  late final AnimatedMapController _animatedMapController =
      AnimatedMapController(
    vsync: hook.vsync,
    // duration: hook.duration,
    // reverseDuration: hook.reverseDuration,
    // debugLabel: hook.debugLabel,
    // lowerBound: hook.lowerBound,
    // upperBound: hook.upperBound,
    // animationBehavior: hook.animationBehavior,
    // value: hook.initialValue,
  );

  @override
  void didUpdateHook(_AnimatedMapControllerHook oldHook) {
    super.didUpdateHook(oldHook);
    if (hook.vsync != oldHook.vsync) {
      // _animatedMapController.resync(hook.vsync);
      //TODO need to be checked
      // _animatedMapController.vsync = hook.vsync;
    }

    // if (hook.duration != oldHook.duration) {
    //   _animatedMapController.duration = hook.duration;
    // }

    // if (hook.reverseDuration != oldHook.reverseDuration) {
    //   _animatedMapController.reverseDuration = hook.reverseDuration;
    // }
  }

  @override
  AnimatedMapController build(BuildContext context) {
    return _animatedMapController;
  }

  @override
  void dispose() {
    _animatedMapController.dispose();
  }

  @override
  bool get debugHasShortDescription => false;

  @override
  String get debugLabel => 'useAnimatedMapController';
}
