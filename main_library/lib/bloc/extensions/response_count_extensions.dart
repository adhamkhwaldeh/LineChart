import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/helpers/exceptions_extensions.dart';
import 'package:main_library/data/responses/base_response.dart';

extension ResponseCountExtensions<T> on Future<BaseResponse<int>> {
  Future<BaseState<T>> asBaseStateForCount<T>() async {
    try {
      BaseResponse<int> value = await this;
      if (value.status) {
        return BaseStateCountLoadedSuccessfully<T>(data: value.data!);
      } else {
        return const BaseStateInternalServerError(error: "");
      }
    } catch (e) {
      return e.asBaseStateForException<T>();
    }
  }
}
