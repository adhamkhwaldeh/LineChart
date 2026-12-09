import 'package:main_library/api_services/base_api_service.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';
import 'package:main_library/data/responses/base_paging_response.dart';
import 'package:main_library/data/responses/base_response.dart';

class ApiBaseInterface<T, V, S extends BaseApiService> {
  final S apiService;

  ApiBaseInterface(this.apiService);

  Future<BaseResponse<List<T>>> loadList(BaseEventCRUDLoadList<T, V> event) {
    // TODO: implement loadList
    throw UnimplementedError();
  }

  Future<BaseResponse<int>> loadCount(BaseEventCRUDLoadCount<T, V> event) {
    // TODO: implement loadList
    throw UnimplementedError();
  }

  Future<BasePagingResponse<T>> pageList(
    BaseEventCRUDLoadPagingList<T, V> event,
  ) {
    // TODO: implement loadList
    throw UnimplementedError();
  }

  Future<BaseResponse<T>> loadModelById(BaseEventCRUDLoadDetails<T, V> event) {
    // TODO: implement loadList
    throw UnimplementedError();
  }

  Future<BaseResponse<T>> modelAdd(BaseEventCRUDManage<T, V> event) {
    // TODO: implement loadList
    throw UnimplementedError();
  }

  Future<BaseResponse<T>> modelEdit(BaseEventCRUDManage<T, V> event) {
    // TODO: implement loadList
    throw UnimplementedError();
  }

  Future<BaseResponse<T>> modelManage(BaseEventCRUDManage<T, V> event) {
    // TODO: implement loadList
    throw UnimplementedError();
  }

  Future<BaseResponse<String>> modelManageForString(
    BaseEventCRUDManageForString<T, V> event,
  ) {
    // TODO: implement loadList
    throw UnimplementedError();
  }
}
