import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/helpers/exceptions_extensions.dart';
import 'package:main_library/data/responses/base_response.dart';

extension ResponseListExtensions<T> on Future<BaseResponse<List<T>>> {
  Future<BaseState<T>> asBaseStateForList() async {
    try {
      BaseResponse<List<T>> value = await this;
      if (value.status) {
        return BaseStateListLoadedSuccessfully<T>(
          data: value.data!,
          pageSize: value.data!.length,
          page: value.data!.length,
          total: value.data!.length,
          lastPage: true,
        );
      } else {
        return const BaseStateInternalServerError(error: "");
      }
    } catch (e) {
      return e.asBaseStateForException<T>();
    }
  }
}
