import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:main_library/widget_3parties/states_layout/states_empty_widget.dart';
import 'package:main_library/widget_3parties/states_layout/states_error_widget.dart';
import 'package:main_library/widget_3parties/states_layout/states_loading_widget.dart';

typedef SucViewBuilder<T> = Widget Function(T data);
typedef FutureFuc<T> = Future<T> Function();

class StateLayoutController {
  late Function refresh;
  void callRefresh() {
    refresh();
  }
}

class StatesWidget<T> extends StatefulWidget {
  final FutureFuc<T> future;
  final SucViewBuilder<T> builder;
  final StateLayoutController? controller;
  const StatesWidget({
    super.key,
    required this.future,
    required this.builder,
    this.controller,
  });

  @override
  State<StatesWidget<T>> createState() {
    return _StateLayoutState<T>();
  }
}

class _StateLayoutState<T> extends State<StatesWidget<T>> {
  late Future<T> _future;
  @override
  void initState() {
    super.initState();
    _future = widget.future();
    if (widget.controller != null) {
      widget.controller?.refresh = _refresh;
    }
  }

  void _refresh() {
    setState(() {
      _future = widget.future();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.done) {
          if (snap.hasError) {
            final error = snap.error;
            return StatesErrorWidget(
              onError: onError,
              errorInfo: (error is Exception) ? error.toString() : null,
            );
          } else if (snap.hasData && snap.data != null) {
            return widget.builder(snap.data as T);
          } else {
            return const StatesEmptyWidget();
          }
        } else if (snap.connectionState == ConnectionState.waiting) {
          return const StatesLoadingLayout();
        } else {
          return StatesErrorWidget(
            onError: onError,
          );
        }
      },
    );
  }

  void onError() {
    setState(() {
      _future = widget.future();
    });
  }
}
