import 'package:enpal_assignment/data/models/user_model.dart';
import 'package:enpal_assignment/di/di.dart';
import 'package:main_library/api_services/connectivity/connectivity_request_retry.dart';
import 'package:main_library/bloc/helpers/base_state_helper.dart';
import 'package:enpal_assignment/repositories/implementations/iuser_repository.dart';
import 'package:main_library/bloc/base/base_crud_bloc.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';

class UserBloc extends BaseCRUDBloc<String, UserModel, BaseFilterModel> {
  UserBloc(IUserRepository repository)
      : super(
          repository,
          getIt<ConnectivityRequestRetry>(),
          const BaseStateInitial(),
        ) {
    on<BaseEventCRUDLoadPagingList<UserModel, BaseFilterModel>>(
      (event, emit) async {
        emit(const BaseStateLoading());
        try {
          //Load the data from the api
          var dt = await repository.pageList(event);

          // UserListResponse dt = await repository.pageList(
          //   event.filter.page,
          //   event.filter.pageSize,
          // );
          emit(const BaseStateDismissLoading());
          emit(dt);
          // if (dt.users.isNotEmpty) {
          //   emit(
          //     BaseStateListLoadedSuccessfully(
          //       data: dt.users,
          //       lastPage: dt.total <= event.filter.page * event.filter.pageSize,
          //       pageSize: 20,
          //       total: dt.total,
          //       page: event.filter.page,
          //     ),
          //   );
          // } else {
          //   emit(const BaseStateNoDataFound());
          // }
        } catch (error) {
          if (isClosed) return;
          emit(const BaseStateDismissLoading());

          emit(BaseStateHelper.getEither(error as Exception));
        }
      },
    );
  }

  @override
  void dispose() {}
}
