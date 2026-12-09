import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/helpers/exceptions_extensions.dart';
import 'package:main_library/data/responses/base_paging_response.dart';

extension ResponsePagingExtensions<T> on Future<BasePagingResponse<T>> {
  Future<BaseState<T>> asBaseStateForPaging() async {
    try {
      BasePagingResponse<T> value = await this;
      if (value.status) {
        return BaseStateListLoadedSuccessfully<T>(
          data: value.data!,
          pageSize: value.pageSize,
          page: value.page,
          total: value.total,
          lastPage: value.total <= value.page * value.pageSize,
        );
      } else {
        return const BaseStateInternalServerError(error: "");
      }
    } catch (e) {
      return e.asBaseStateForException<T>();
    }
  }
}
