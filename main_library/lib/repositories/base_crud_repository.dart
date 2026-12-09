import 'package:main_library/api_services/base_api_service.dart';
import 'package:main_library/api_services/interfaces/api_base_interface.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/extensions/response_count_extensions.dart';
import 'package:main_library/bloc/extensions/response_extensions.dart';
import 'package:main_library/bloc/extensions/response_list_extensions.dart';
import 'package:main_library/bloc/extensions/response_manage_string_extensions.dart';
import 'package:main_library/bloc/extensions/response_paging_extensions.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';
import 'package:main_library/data/model/base_model.dart';
import 'package:main_library/data/orm/base_orm_database.dart';
import 'package:main_library/repositories/base_repository.dart';

abstract class BaseCRUDRepository<
  T extends BaseModel,
  V extends BaseFilterModel
>
    extends BaseRepository {
  final ApiBaseInterface<T, V, BaseApiService> apiBaseInterface;

  BaseCRUDRepository(this.apiBaseInterface, BaseOrmDatabase appDataBase)
    : super(apiBaseInterface.apiService, appDataBase);

  BaseCRUDRepository.named(this.apiBaseInterface, BaseOrmDatabase appDataBase)
    : super(apiBaseInterface.apiService, appDataBase);

  Future<BaseState<T>> loadList(BaseEventCRUDLoadList<T, V> event) =>
      apiBaseInterface.loadList(event).asBaseStateForList();

  Future<BaseState<T>> loadCount(BaseEventCRUDLoadCount<T, V> event) =>
      apiBaseInterface.loadCount(event).asBaseStateForCount<T>();

  Future<BaseState<T>> pageList(BaseEventCRUDLoadPagingList<T, V> event) =>
      apiBaseInterface.pageList(event).asBaseStateForPaging();

  Future<BaseState<T>> loadModelById(BaseEventCRUDLoadDetails<T, V> event) =>
      apiBaseInterface.loadModelById(event).asBaseStateForSuccess();

  Future<BaseState<T>> modelManage(BaseEventCRUDManage<T, V> event) =>
      apiBaseInterface.modelManage(event).asBaseStateForSave();

  Future<BaseState<T>> modelManageForString(
    BaseEventCRUDManageForString<T, V> event,
  ) => apiBaseInterface
      .modelManageForString(event)
      .asBaseStateForSaveAsString<T>();
}
