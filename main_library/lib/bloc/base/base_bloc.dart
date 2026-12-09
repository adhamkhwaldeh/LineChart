import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:main_library/bloc/base_event/base_event.dart';
import 'package:main_library/bloc/base_state/base_state.dart';

abstract class BaseBloc<T extends BaseEvent, G extends BaseState>
    extends Bloc<T, G> {
  BaseBloc(super.initialState);

  void dispose();
}
