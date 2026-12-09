import 'package:enpal_assignment/data/models/user_model.dart';
import 'package:enpal_assignment/data/orm_moor/app_database.dart';
import 'package:enpal_assignment/data/responses/user_list_response.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';
import 'package:main_library/repositories/base_crud_repository.dart';

import '../../api_services/interfaces/api_user_interface.dart';

class IUserRepository extends BaseCRUDRepository<UserModel, BaseFilterModel> {
  IUserRepository(
    ApiUserInterface super.apiInterface,
    AppDatabase super.database,
  );
}
