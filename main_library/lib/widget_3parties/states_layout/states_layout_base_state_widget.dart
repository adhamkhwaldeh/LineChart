import 'package:material_ui/material_ui.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/base_state/base_state_result.dart';
import 'package:main_library/widget_3parties/states_layout/states_empty_widget.dart';
import 'package:main_library/widget_3parties/states_layout/states_error_widget.dart';
import 'package:main_library/widget_3parties/states_layout/states_internal_server_error_widget.dart';
import 'package:main_library/widget_3parties/states_layout/states_loading_widget.dart';
import 'package:main_library/widget_3parties/states_layout/states_no_internet_connection_widget.dart';
import 'package:main_library/widget_3parties/states_layout/states_not_authorized_widget.dart';

typedef SuccussViewBuilder<T> = Widget Function(T data);

class StatesLayoutBaseStateWidget<T> extends StatelessWidget {
  final Stream<BaseState<T>> stateStream;

  final BaseState<T>? initialState;

  final SuccussViewBuilder<T>? successBuilder;

  final SuccussViewBuilder<List<T>>? successListBuilder;

  final SuccussViewBuilder<BaseStateResult>? successFeaturedBuilder;

  final VoidCallback? onRetry;

  final VoidCallback? onRequestAuthentication;

  const StatesLayoutBaseStateWidget({
    super.key,
    required this.stateStream,
    this.initialState,
    this.successBuilder,
    this.successListBuilder,
    this.successFeaturedBuilder,
    this.onRetry,
    this.onRequestAuthentication,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BaseState<T>>(
      initialData: initialState ?? BaseStateInitial<T>(),
      stream: stateStream,
      builder: (context, snapshot) {
        final state = snapshot.data;
        return Container(
          child: switch (state) {
            BaseStateInitial() => Container(),
            BaseStateLoading() => const StatesLoadingLayout(),
            BaseStateProgress() => const StatesLoadingLayout(),
            BaseStateDismissLoading() => Container(),
            BaseStateNoDataFound() => const StatesEmptyWidget(),
            BaseStateNoInternetConnection() => StatesNoInternetConnectionWidget(
              onError: onRetry,
            ),
            BaseStateInternalServerError() => StatesInternalServerErrorWidget(
              onError: onRetry,
            ),
            BaseStateFailure() => StatesErrorWidget(onError: onRetry),
            BaseStateNotAuthorize() => StatesNotAuthorizedWidget(
              onRequestAuthorization: onRequestAuthentication,
            ),
            BaseStateSavedOrUpdatedSuccessfully() => Container(),
            BaseStateListForMapLoadedSuccessfully() => Container(),
            BaseStateLoadedSuccessfully() => successBuilder?.call(state.data),
            BaseStateListLoadedSuccessfully() => successListBuilder?.call(
              state.data,
            ),
            BaseStateFeatured() => successFeaturedBuilder?.call(
              state.baseStateResult,
            ),
            BaseState<T>() => Container(),
            null => Container(),
          },
        );
      },
    );
  }
}
