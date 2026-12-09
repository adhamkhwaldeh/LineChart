import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:main_library/bloc/base_event/base_event.dart';

part 'base_event_crud.freezed.dart';

@freezed
sealed class BaseEventCRUD<T, V> extends BaseEvent with _$BaseEventCRUD {
  BaseEventCRUD._() : super();

  //TODO need to be enhanced and passing the filter instead of the payload
  factory BaseEventCRUD.initiate([@Default(null) dynamic payload]) =
      BaseEventCRUDInitiate;

  //TODO need to be enhanced and passing the filter instead of the payload
  factory BaseEventCRUD.loadingList([@Default(null) dynamic payload]) =
      BaseEventCRUDLoadList;

  factory BaseEventCRUD.loadingCount([@Default(null) dynamic payload]) =
      BaseEventCRUDLoadCount;

  //TODO need to be enhanced and passing the filter instead of the payload
  factory BaseEventCRUD.loadingCachedList([@Default(null) dynamic payload]) =
      BaseEventCRUDLoadCachedList;

  factory BaseEventCRUD.loadDetails(String id) = BaseEventCRUDLoadDetails<T, V>;

  factory BaseEventCRUD.allForMap(V filter) = BaseEventCRUDAllForMap<T, V>;

  factory BaseEventCRUD.loadPagingList(V filter) =
      BaseEventCRUDLoadPagingList<T, V>;

  factory BaseEventCRUD.manage(T model) = BaseEventCRUDManage<T, V>;

  factory BaseEventCRUD.manageForString(T model) =
      BaseEventCRUDManageForString<T, V>;

  factory BaseEventCRUD.delete(T model) = BaseEventCRUDDelete<T, V>;
}
