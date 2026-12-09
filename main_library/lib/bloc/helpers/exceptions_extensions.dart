import 'dart:io';

import 'package:dio/dio.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/data/responses/base_error_response.dart';

extension ResponseEitherExtensions on Object {
  BaseState<T> asBaseStateForException<T>() {
    try {
      if (this is DioException) {
        var e = this as DioException;
        if (e.type == DioExceptionType.badResponse) {
          if (e.response?.statusCode == HttpStatus.unauthorized) {
            BaseErrorResponse res = BaseErrorResponse.fromJson(
              Map<String, dynamic>.from(e.response?.data),
            );
            return BaseStateNotAuthorize<T>(error: res.message ?? "");
          } else if (e.response?.statusCode == HttpStatus.notFound) {
            BaseErrorResponse res = BaseErrorResponse.fromJson(
              Map<String, dynamic>.from(e.response?.data),
            );
            return BaseStateNotAuthorize<T>(error: res.message ?? "");
          } else if (e.response?.statusCode == HttpStatus.badRequest) {
            BaseErrorResponse res = BaseErrorResponse.fromJson(
              Map<String, dynamic>.from(e.response?.data),
            );
            return BaseStateNotAuthorize<T>(error: res.message ?? "");
          }
        } else if (e.type == DioExceptionType.unknown) {
          return BaseStateNoInternetConnection<T>();
        } else {
          return BaseStateInternalServerError<T>(error: e.toString());
        }
        return BaseStateInternalServerError<T>(error: e.toString());
      } else if (this is Exception) {
        var e = this as Exception;
        return BaseStateInternalServerError<T>(error: e.toString());
      } else {
        return BaseStateInternalServerError<T>(error: toString());
      }
    } catch (e) {
      return BaseStateInternalServerError<T>(error: e.toString());
    }
  }
}
