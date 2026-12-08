import 'package:injectable/injectable.dart';
import 'package:enpal_assignment/api_services/api_service.dart';
import 'package:enpal_assignment/data/posts/refresh_model.dart';
import 'package:enpal_assignment/data/posts/sign_in_model.dart';
import 'package:enpal_assignment/data/responses/sign_in_response.dart';
import 'package:enpal_assignment/repositories/implementations/iaccount_repository.dart';

@lazySingleton
class AccountRepository implements IAccountRepository {
  final ApiService apiService;

  AccountRepository(this.apiService);

  @override
  Future<SignInResponse> auth({required SignInModel signInModel}) async {
    return apiService.auth(signInModel);
  }

  @override
  Future<SignInResponse> refresh({required RefreshModel refreshModel}) async {
    return apiService.refresh(refreshModel);
  }
}
