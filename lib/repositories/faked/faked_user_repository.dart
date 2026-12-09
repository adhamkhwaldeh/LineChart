import 'package:enpal_assignment/data/models/user_model.dart';
import 'package:injectable/injectable.dart';
import 'package:enpal_assignment/repositories/faked/dummy_data_helper.dart';
import 'package:enpal_assignment/repositories/implementations/iuser_repository.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';

@lazySingleton
class FakedUserRepository extends IUserRepository {
  FakedUserRepository(super.apiInterface, super.database);

  @override
  Future<BaseState<UserModel>> pageList(
      BaseEventCRUDLoadPagingList<UserModel, BaseFilterModel> event) async {
    return Future.microtask(
      () => BaseStateListLoadedSuccessfully(
          data: DummyDataHelper.userList,
          pageSize: 20,
          page: 1,
          total: 60,
          lastPage: true),
    );
  }
}
