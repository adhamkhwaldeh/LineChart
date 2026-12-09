import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/helpers/exceptions_extensions.dart';
import 'package:main_library/data/responses/base_response.dart';
import 'package:dio/dio.dart';
import 'dart:io';

extension ResponseExtensions<T> on Future<BaseResponse<T>> {
  Stream<BaseState<T>> asSteamBaseStateForSuccess() async* {
    yield const BaseStateLoading();
    try {
      BaseState<T>? returnState;
      await then(
        (BaseResponse<T> value) async {
          if (value.status) {
            if (value.data != null) {
              returnState = BaseStateLoadedSuccessfully<T>(data: value.data!);
            } else {
              returnState = const BaseStateInternalServerError(error: "");
            }
          } else {
            returnState = const BaseStateInternalServerError(error: "");
          }
        },
        onError: (e) async {
          return e.asBaseStateForException<T>();
        },
      );
      yield const BaseStateDismissLoading();
      if (returnState != null) yield returnState!;
    } catch (error) {
      yield const BaseStateDismissLoading();
      yield error.asBaseStateForException<T>();
    }
  }

  Future<BaseState<T>> asBaseStateForSuccess() async {
    try {
      BaseResponse<T> value = await this;
      if (value.status && value.data != null) {
        return BaseStateLoadedSuccessfully<T>(data: value.data!);
      } else {
        var errorJoint = value.errors?.values?.join('\n') ?? "";
        if (value.statusCode == HttpStatus.unauthorized) {
          return BaseStateNotAuthorize<T>(error: errorJoint);
        } else if (value.statusCode == HttpStatus.unprocessableEntity) {
          return BaseStateNotAuthorize<T>(error: errorJoint);
        } else if (value.statusCode == HttpStatus.notFound) {
          return BaseStateNotAuthorize<T>(error: errorJoint);
        } else if (value.statusCode == HttpStatus.badRequest) {
          return BaseStateNotAuthorize<T>(error: errorJoint);
        }
        return BaseStateInternalServerError(error: errorJoint);
      }
    } catch (e) {
      return e.asBaseStateForException<T>();
    }
  }

  Future<BaseState<T>> asBaseStateForSave() async {
    try {
      BaseResponse<T> value = await this;
      if (value.status) {
        return BaseStateSavedOrUpdatedSuccessfully<T>(data: value.data);
      } else {
        return const BaseStateInternalServerError(error: "");
      }
    } catch (e) {
      return e.asBaseStateForException<T>();
    }
  }
}
