import 'package:injectable/injectable.dart';
import 'package:enpal_assignment/data/responses/user_list_response.dart';
import 'package:enpal_assignment/repositories/faked/dummy_data_helper.dart';
import 'package:enpal_assignment/repositories/implementations/iuser_repository.dart';

@lazySingleton
class FakedUserRepository implements IUserRepository {
  FakedUserRepository();

  @override
  Future<UserListResponse> pageList(int page, int limit) async {
    return UserListResponse(users: DummyDataHelper.userList, total: 60);
  }
}
