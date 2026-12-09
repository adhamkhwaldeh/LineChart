import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:main_library/helpers/flutter_status_bar_color_helper.dart';

// part of 'hooks.dart';

/// Mark a widget using this hook as needing to stay alive even when it's in a
/// lazy list that would otherwise remove it.
///
void useStatusBarColor(Color? statusBarColor) {
  use(_StatusBarColorHook(statusBarColor: statusBarColor));
}

class _StatusBarColorHook extends Hook<void> {
  const _StatusBarColorHook({required this.statusBarColor});

  final Color? statusBarColor;

  @override
  HookState<void, _StatusBarColorHook> createState() =>
      _StatusBarColorHookState();
}

class _StatusBarColorHookState extends HookState<void, _StatusBarColorHook>
    with WidgetsBindingObserver {
  @override
  void build(BuildContext context) {
    if (hook.statusBarColor != null) {
      FlutterStatusBarColorHelper.setColor(hook.statusBarColor!);
    }
  }

  @override
  void initHook() {
    super.initHook();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // print("app state now is $state");
    // These are the callbacks
    switch (state) {
      case AppLifecycleState.resumed:
        if (hook.statusBarColor != null) {
          FlutterStatusBarColorHelper.setColor(hook.statusBarColor!);
        }
        // widget is resumed
        break;
      case AppLifecycleState.inactive:
        // widget is inactive
        break;
      case AppLifecycleState.paused:
        // widget is paused
        break;
      case AppLifecycleState.detached:
        // widget is detached
        break;
      case AppLifecycleState.hidden:
        // Handle this case.
        break;
    }

    super.didChangeAppLifecycleState(state);
  }

  @override
  Object? get debugValue => hook.statusBarColor;

  @override
  String get debugLabel => 'useStatusBarColor';
}
