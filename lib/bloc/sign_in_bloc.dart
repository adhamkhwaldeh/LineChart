import 'dart:core';
import 'package:enpal_assignment/bloc/base_events/sign_in_event.dart';
import 'package:main_library/bloc/base/base_bloc.dart';
import 'package:main_library/bloc/helpers/base_state_helper.dart';
import 'package:enpal_assignment/data/posts/refresh_model.dart';
import 'package:enpal_assignment/data/posts/sign_in_model.dart';
import 'package:enpal_assignment/repositories/general_repository.dart';

import 'package:enpal_assignment/repositories/implementations/iaccount_repository.dart';
import 'package:main_library/bloc/base_state/base_state.dart';

class SignInBloc extends BaseBloc<SignInEvent, BaseState> {
  final IAccountRepository repository;

  final GeneralRepository generalRepository;

  SignInBloc(this.repository, this.generalRepository)
      : super(const BaseStateInitial()) {
    on<SignInEventAuth>(
      (event, emit) async {
        try {
          emit(const BaseStateLoading());
          var dt = await repository.auth(
            signInModel: SignInModel(email: event.email),
          );
          emit(const BaseStateDismissLoading());

          emit(BaseStateLoadedSuccessfully(data: dt));
        } catch (error) {
          emit(BaseStateHelper.getEither(error as Exception));
        }
      },
    );

    on<SignInEventRefresh>(
      (event, emit) async {
        try {
          emit(const BaseStateLoading());
          var dt = await repository.refresh(
              refreshModel: RefreshModel(refresh_token: event.refresh_token));
          emit(const BaseStateDismissLoading());

          emit(BaseStateLoadedSuccessfully(data: dt));
        } catch (error) {
          emit(BaseStateHelper.getEither(error as Exception));
        }
      },
    );
  }

  @override
  void dispose() {}
}
