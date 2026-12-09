import 'package:main_library/api_services/base_api_service.dart';
import 'package:main_library/data/orm/base_orm_database.dart';

abstract class BaseRepository {
  final BaseApiService apiService;
  final BaseOrmDatabase appDataBase;

  BaseRepository(this.apiService, this.appDataBase);
}
