import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/get_localization/base_l10s.dart';
import 'package:main_library/helpers/snack_bar_helper.dart';
import 'package:main_library/widgets/code_first_progress_dialog.dart';

class BaseStateHelper {
  static void bindEitherBaseState(BaseState baseState, ProgressDialog pr) {
    switch (baseState) {
      case BaseStateInitial _:
        break;
      case BaseStateProgress _:
        break;
      case BaseStateLoading _:
        pr.show();
        break;
      case BaseStateDismissLoading _:
        pr.hide();
        break;
      case BaseStateNoInternetConnection _:
        FocusManager.instance.primaryFocus?.unfocus();
        SnackBarHelper.errorSnackBar(
          BaseL10S.internetIssue.tr,
          BaseL10S.pleaseCheckYourInternetConnection.tr,
        );
        break;
      case BaseStateInternalServerError _:
        FocusManager.instance.primaryFocus?.unfocus();
        SnackBarHelper.errorSnackBar(
          BaseL10S.notAuthorized.tr,
          baseState.error,
        );
        break;
      case BaseStateNotAuthorize _:
        SnackBarHelper.errorSnackBar(
          BaseL10S.notAuthorized.tr,
          baseState.error,
        );
        break;
      case BaseStateFailure _:
        FocusManager.instance.primaryFocus?.unfocus();
        SnackBarHelper.errorSnackBar(
          BaseL10S.unexpectedErrorHappened.tr,
          baseState.error,
        );
        break;
      default:
        if (pr.isShowing()) {
          pr.hide();
        }
        break;
    }
  }

  static BaseState<T> getEither<T>(Exception error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.connectionError:
        case DioExceptionType.cancel:
          return const BaseStateNoInternetConnection();
        case DioExceptionType.badCertificate:
          return BaseStateNotAuthorize(
            error: error.response?.statusMessage?.toString() ?? "",
          );

        case DioExceptionType.badResponse:
          if (error.response?.statusCode == HttpStatus.unauthorized) {
            return BaseStateNotAuthorize(
              error: error.response?.statusMessage?.toString() ?? "",
            );
          } else if (error.response?.statusCode == HttpStatus.notFound) {
            return const BaseStateNoDataFound();
          } else if (error.response?.statusCode == HttpStatus.badRequest) {
            return BaseStateInternalServerError(
              error: error.response?.statusMessage?.toString() ?? "",
            );
          }
          return BaseStateFailure(
            error: error.response?.statusMessage?.toString() ?? "",
          );
        case DioExceptionType.unknown:
          return BaseStateFailure(
            error: error.response?.statusMessage?.toString() ?? "",
          );
      }
    } else {
      return BaseStateFailure(error: error.toString());
    }
  }
}
