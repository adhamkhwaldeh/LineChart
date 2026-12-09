import 'package:enpal_assignment/data/models/user_model.dart';
import 'package:injectable/injectable.dart';
import 'package:enpal_assignment/repositories/implementations/iuser_repository.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/extensions/response_paging_extensions.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';

@lazySingleton
class UserRepository extends IUserRepository {
  UserRepository(
    super.apiInterface,
    super.database,
  );

  @override
  Future<BaseState<UserModel>> pageList(
          BaseEventCRUDLoadPagingList<UserModel, BaseFilterModel> event) =>
      apiBaseInterface.pageList(event).asBaseStateForPaging();

// @override
  // Future<UserListResponse> pageList(int page, int limit) async {
  //   return apiInterface.getUsers(page: page, limit: limit);
  // }
}
