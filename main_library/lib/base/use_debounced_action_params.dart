import 'dart:async';
// For mustCallSuper
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// A custom hook that provides a debounced function accepting one argument.
///
/// Takes a [callback] function `void Function(T)` to execute after the [delay]
/// duration has passed without any further calls to the returned function.
/// The [callback] will be executed with the argument passed in the *last* call
/// to the debounced function.
///
/// Returns a function `void Function(T)` that should be called to trigger the debounce timer.
void Function(T) useDebouncedActionParams<T>(void Function(T) callback, Duration delay) {
  // Use the custom Hook implementation and cast the result
  final func = use(DebouncedActionParamsHook<T>(callback: callback, delay: delay));
  // Cast the returned Function back to the specific type
  return func as void Function(T);
}

// --- Private Hook Implementation ---

// Change the Hook's return type to Function
class DebouncedActionParamsHook<T> extends Hook<Function> {
  const DebouncedActionParamsHook({required this.callback, required this.delay});

  final void Function(T) callback;
  final Duration delay;

  @override
  _DebouncedActionParamsHookState<T> createState() => _DebouncedActionParamsHookState<T>();
}

// Adjust the HookState accordingly
class _DebouncedActionParamsHookState<T>
    extends HookState<Function, DebouncedActionParamsHook<T>> {
  Timer? _timer;
  T? _latestArgument;
  bool _hasArgument = false; // Flag to track if an argument was actually passed

  // Keep the internal function specific
  late void Function(T) _debouncedFunc;

  @override
  void initHook() {
    super.initHook();
    // Create the initial debounced function
    _createDebouncedFunction();
  }

  // Helper to create the actual debounced function logic
  void _createDebouncedFunction() {
    _debouncedFunc = (T argument) {
      // Store the latest argument
      _latestArgument = argument;
      _hasArgument = true; // Mark that we received an argument

      // Cancel any existing timer when the debounced function is called again
      _timer?.cancel();

      // Start a new timer
      _timer = Timer(hook.delay, () {
        // Check if an argument was passed before executing
        if (_hasArgument) {
          try {
            // Execute the provided callback with the latest argument after the delay
            // We use 'as T' because _hasArgument guarantees _latestArgument was set.
            hook.callback(_latestArgument as T);
          } catch (e, s) {
            // Log error if the callback fails
            // Consider using a proper logger instead of print for production apps
            print('Error executing debounced callback: $e\n$s');
            // Optionally rethrow or handle otherwise
          } finally {
             // Reset the flag and clear the argument after execution
             _hasArgument = false;
             _latestArgument = null;
          }
        }
      });
    };
  }

  @override
  void didUpdateHook(DebouncedActionParamsHook<T> oldHook) { // Use the correct hook type here
    super.didUpdateHook(oldHook);
    // If the callback or delay changes, recreate the function closure
    // to capture the new values.
    if (hook.callback != oldHook.callback || hook.delay != oldHook.delay) {
       // Cancel existing timer before potentially changing the callback logic
       _timer?.cancel();
      _createDebouncedFunction();
    }
  }

  @override
  Function build(BuildContext context) { // Return the less specific Function type
    // Return the stable debounced function reference
    return _debouncedFunc;
  }

  @override
  @mustCallSuper
  void dispose() {
    _timer?.cancel();
    _timer = null; // Help garbage collection
    _latestArgument = null;
    _hasArgument = false;
    super.dispose();
  }

  @override
  Object? get debugValue => hook.delay; // Show delay in debug tools

  @override
  String get debugLabel => 'useDebouncedActionParams<$T>'; // Generic type in label
}
