import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:main_library/bloc/base_state/base_state_result.dart';
import 'package:main_library/data/model/location_map_model.dart';

part 'base_state.freezed.dart';

@freezed
abstract class BaseState<T> with _$BaseState {
  const factory BaseState.initial() = BaseStateInitial<T>;

  const factory BaseState.loading() = BaseStateLoading<T>;

  const factory BaseState.progress({required int progress}) =
      BaseStateProgress<T>;

  const factory BaseState.dismissLoading() = BaseStateDismissLoading<T>;

  const factory BaseState.noDataFound() = BaseStateNoDataFound<T>;

  const factory BaseState.noInternetConnection() =
      BaseStateNoInternetConnection<T>;

  const factory BaseState.internalServerError({required String error}) =
      BaseStateInternalServerError<T>;

  const factory BaseState.failure({required String error}) =
      BaseStateFailure<T>;

  const factory BaseState.notAuthorize({required String error}) =
      BaseStateNotAuthorize<T>;

  const factory BaseState.savedOrUpdatedSuccessfully({
    T? data,
    String? response,
  }) = BaseStateSavedOrUpdatedSuccessfully<T>;

  const factory BaseState.loadedSuccessfully({required T data}) =
      BaseStateLoadedSuccessfully<T>;

  const factory BaseState.listForMapLoadedSuccessfully({
    required List<LocationMapModel> data,
  }) = BaseStateListForMapLoadedSuccessfully<T>;

  const factory BaseState.listLoadedSuccessfully({
    required List<T> data,
    required int pageSize,
    required int page,
    required int total,
    required bool lastPage,
  }) = BaseStateListLoadedSuccessfully<T>;

  const factory BaseState.countLoadedSuccessfully({required int data}) =
      BaseStateCountLoadedSuccessfully<T>;

  const factory BaseState.featured({required BaseStateResult baseStateResult}) =
      BaseStateFeatured<T>;

}
