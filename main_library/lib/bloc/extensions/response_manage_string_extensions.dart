import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/helpers/exceptions_extensions.dart';
import 'package:main_library/data/responses/base_response.dart';

extension ResponseExtensions on Future<BaseResponse<String>> {
  Future<BaseState<T>> asBaseStateForSaveAsString<T>() async {
    try {
      BaseResponse<String> value = await this;
      if (value.status) {
        return BaseStateSavedOrUpdatedSuccessfully<T>(response: value.data);
      } else {
        return const BaseStateInternalServerError(error: "");
      }
    } catch (e) {
      return e.asBaseStateForException<T>();
    }
  }
}
