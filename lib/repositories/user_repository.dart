import 'package:injectable/injectable.dart';
import 'package:enpal_assignment/api_services/api_service.dart';
import 'package:enpal_assignment/data/responses/user_list_response.dart';
import 'package:enpal_assignment/repositories/implementations/iuser_repository.dart';

@lazySingleton
class UserRepository implements IUserRepository {
  final ApiService apiInterface;
  UserRepository(this.apiInterface);

  @override
  Future<UserListResponse> pageList(int page, int limit) async {
    return apiInterface.getUsers(page: page, limit: limit);
  }
}
