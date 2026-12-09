import 'package:enpal_assignment/api_services/api_client_services/api_user_service.dart';
import 'package:enpal_assignment/data/models/user_model.dart';
import 'package:injectable/injectable.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';
import 'package:main_library/api_services/interfaces/api_base_interface.dart';
import 'package:main_library/data/responses/base_paging_response.dart';

@lazySingleton
class ApiUserInterface
    extends ApiBaseInterface<UserModel, BaseFilterModel, ApiUserService> {
  ApiUserInterface(super.apiService);

  @override
  Future<BasePagingResponse<UserModel>> pageList(
    BaseEventCRUDLoadPagingList<UserModel, BaseFilterModel> event,
  ) async {
    final page = event.filter.page;
    final pageSize = event.filter.pageSize;
    final response = await apiService.getUsers(page: page, limit: pageSize);
    final pageCount = (response.total + pageSize - 1) ~/ pageSize;

    return BasePagingResponse<UserModel>(
      null, // errors
      response.users,
      true, // status
      null, // statusCode
      null, // returnMessage
      pageCount,
      pageSize,
      page,
      response.total,
    );
  }
}
