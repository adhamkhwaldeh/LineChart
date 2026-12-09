import 'package:main_library/api_services/connectivity/connectivity_request_retry.dart';
import 'package:main_library/bloc/base/base_bloc.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';
import 'package:main_library/data/model/base_model.dart';
import 'package:main_library/repositories/base_crud_repository.dart';

abstract class BaseCRUDBloc<
  KeyId,
  T extends BaseModel<KeyId>,
  V extends BaseFilterModel
>
    extends BaseBloc<BaseEventCRUD<T, V>, BaseState<T>> {
  BaseCRUDRepository<T, V> repository;
  ConnectivityRequestRetry connectivityRequestRetry;

  BaseCRUDBloc(
    this.repository,
    this.connectivityRequestRetry,
    BaseState<T> initialState,
  ) : super(initialState) {
    on<BaseEventCRUDInitiate<T, V>>((event, emit) {
      emit(initialState);
    });

    on<BaseEventCRUDLoadPagingList<T, V>>((event, emit) async {
      if (isClosed) return;

      emit(const BaseStateLoading());
      BaseState<T> result = await repository.pageList(event);
      emit(const BaseStateDismissLoading());
      emit(result);

      // emit(const BaseStateLoading());
      // try {
      //   BasePagingResponse<T> dt = await repository.pageList(event);

      //   emit(const BaseStateDismissLoading());

      //   emit(
      //     BaseStateListLoadedSuccessfully<T>(
      //       data: dt.data,
      //       // lastPage: dt.page == dt.pageCount,
      //       lastPage: dt.total <= dt.page * dt.pageSize,
      //     ),
      //   );
      // } catch (error) {
      //   if (isClosed) return;
      //   emit(const BaseStateDismissLoading());
      //   if (error is DioException) {
      //     connectivityRequestRetry.scheduleRequestRetry1<T>(() {
      //       // this.add(event);
      //     });
      //   }
      //   emit(BaseStateFailure(error: error.toString()));
      // }
    });

    on<BaseEventCRUDLoadList<T, V>>((event, emit) async {
      if (isClosed) return;

      emit(const BaseStateLoading());
      BaseState<T> result = await repository.loadList(event);
      emit(const BaseStateDismissLoading());
      emit(result);

      // emit(const BaseStateLoading());
      // try {
      //   BaseResponse<List<T>> dt = await repository.loadList(event);
      //   emit(const BaseStateDismissLoading());
      //   emit(BaseStateListLoadedSuccessfully<T>(data: dt.data, lastPage: true));
      // } catch (error) {
      //   if (isClosed) return;
      //   emit(const BaseStateDismissLoading());
      //   if (error is DioException) {
      //     connectivityRequestRetry.scheduleRequestRetry1<T>(() {
      //       // this.add(event);
      //     });
      //   }
      //   emit(BaseStateFailure(error: error.toString()));
      // }
    });

    on<BaseEventCRUDLoadCount<T, V>>((event, emit) async {
      if (isClosed) return;

      emit(const BaseStateLoading());
      BaseState<T> result = await repository.loadCount(event);
      emit(const BaseStateDismissLoading());
      emit(result);

      // emit(const BaseStateLoading());
      // try {
      //   BaseResponse<List<T>> dt = await repository.loadList(event);
      //   emit(const BaseStateDismissLoading());
      //   emit(BaseStateListLoadedSuccessfully<T>(data: dt.data, lastPage: true));
      // } catch (error) {
      //   if (isClosed) return;
      //   emit(const BaseStateDismissLoading());
      //   if (error is DioException) {
      //     connectivityRequestRetry.scheduleRequestRetry1<T>(() {
      //       // this.add(event);
      //     });
      //   }
      //   emit(BaseStateFailure(error: error.toString()));
      // }
    });

    on<BaseEventCRUDLoadDetails<T, V>>((event, emit) async {
      if (isClosed) return;

      emit(const BaseStateLoading());
      var response = await repository.loadModelById(event);
      emit(const BaseStateDismissLoading());
      emit(response);
      // try {
      //   BaseResponse<T> dt = await repository.loadModelById(event);
      //   emit(const BaseStateDismissLoading());
      //   emit(BaseStateLoadedSuccessfully<T>(data: dt.data));
      // } catch (error) {
      //   emit(const BaseStateDismissLoading());
      //   if (error is DioException) {
      //     connectivityRequestRetry.scheduleRequestRetry1<T>(() {
      //       // this.add(event);
      //     });
      //   }
      //   emit(BaseStateFailure(error: error.toString()));
      // }
    });

    on<BaseEventCRUDManage<T, V>>((event, emit) async {
      if (isClosed) return;

      emit(const BaseStateLoading());
      var response = await repository.modelManage(event);
      emit(const BaseStateDismissLoading());
      emit(response);

      // emit(const BaseStateLoading());
      // try {
      //   BaseResponse<T> dt = await repository.modelManage(event);
      //   emit(const BaseStateDismissLoading());
      //   emit(BaseStateSavedOrUpdatedSuccessfully<T>(data: dt.data));
      // } catch (error) {
      //   emit(const BaseStateDismissLoading());
      //   if (error is DioException) {
      //     connectivityRequestRetry.scheduleRequestRetry1<T>(() {
      //       // this.add(event);
      //     });
      //   }
      //   emit(BaseStateFailure(error: error.toString()));
      // }
    });

    on<BaseEventCRUDManageForString<T, V>>((event, emit) async {
      if (isClosed) return;

      emit(const BaseStateLoading());
      var response = await repository.modelManageForString(event);
      emit(const BaseStateDismissLoading());
      emit(response);

      // emit(const BaseStateLoading());
      // try {
      //   BaseResponse<String> dt = await repository.modelManageForString(event);
      //   emit(const BaseStateDismissLoading());
      //   emit(BaseStateSavedOrUpdatedSuccessfully<T>(data: event.model));
      // } catch (error) {
      //   emit(const BaseStateDismissLoading());
      //   if (error is DioException) {
      //     connectivityRequestRetry.scheduleRequestRetry1<T>(() {
      //       // this.add(event);
      //     });
      //   }
      //   emit(BaseStateFailure(error: error.toString()));
      // }
    });
  }

  @override
  void dispose();
}
