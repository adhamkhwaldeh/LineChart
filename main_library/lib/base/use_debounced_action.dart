import 'dart:async';
// For VoidCallback and mustCallSuper
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// A custom hook that provides a debounced function.
///
/// Takes a [callback] to execute after the [delay] duration has passed
/// without any further calls to the returned function.
///
/// Returns a function that should be called to trigger the debounce timer.
VoidCallback useDebouncedAction(VoidCallback callback, Duration delay) {
  // Use the custom Hook implementation
  return use(_DebouncedActionHook(callback: callback, delay: delay));
}

// --- Private Hook Implementation ---

class _DebouncedActionHook extends Hook<VoidCallback> {
  const _DebouncedActionHook({required this.callback, required this.delay});

  final VoidCallback callback;
  final Duration delay;

  @override
  _DebouncedActionHookState createState() => _DebouncedActionHookState();
}

class _DebouncedActionHookState
    extends HookState<VoidCallback, _DebouncedActionHook> {
  Timer? _timer;
  // Store the debounced function reference to keep it stable
  late VoidCallback _debouncedFunc;

  @override
  void initHook() {
    super.initHook();
    // Create the initial debounced function
    _createDebouncedFunction();
  }

  // Helper to create the actual debounced function logic
  void _createDebouncedFunction() {
    _debouncedFunc = () {
      // Cancel any existing timer when the debounced function is called again
      _timer?.cancel();
      // Start a new timer
      _timer = Timer(hook.delay, () {
        // Execute the provided callback after the delay has passed without interruption
        // Use hook.callback to ensure we always use the latest callback passed in
        hook.callback();
      });
    };
  }

  @override
  void didUpdateHook(_DebouncedActionHook oldHook) {
    super.didUpdateHook(oldHook);
    // If the callback or delay changes, we need to ensure the function
    // captures the new values. Recreating the function closure does this.
    // The stability comes from the fact that the *reference* stored in
    // _debouncedFunc is only replaced here, not on every build.
    if (hook.callback != oldHook.callback || hook.delay != oldHook.delay) {
      _createDebouncedFunction();
    }
  }

  @override
  VoidCallback build(BuildContext context) {
    // Return the stable debounced function reference
    return _debouncedFunc;
  }

  @override
  @mustCallSuper
  void dispose() {
    _timer?.cancel();
    _timer = null; // Help garbage collection
    super.dispose();
  }

  @override
  Object? get debugValue => hook.delay; // Show delay in debug tools

  @override
  String get debugLabel => 'useDebouncedAction';
}
