import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class HookScroller extends Hook<ScrollController> {
  final AnimationController controller;
  const HookScroller(this.controller);
  @override
  HookScrollerState createState() => HookScrollerState();
}

class HookScrollerState extends HookState<ScrollController, HookScroller> {
  late ScrollController scroller;

  void scrollAnimation(
      AnimationController controler, ScrollController scrollController) {
    if (scrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      controler.forward();
    } else if (scrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      controler.reverse();
    } else {
      log("not scrolling rn");
    }
  }

  @override
  void initHook() {
    super.initHook();
    scroller = ScrollController()
      ..addListener(() {
        scrollAnimation(hook.controller, scroller);
      });
  }

  @override
  ScrollController build(BuildContext context) {
    return scroller;
  }

  @override
  void dispose() {
    super.dispose();
    scroller.dispose();
  }
}

ScrollController scrollController(AnimationController controller) {
  return use(HookScroller(controller));
}

