// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'base_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BaseState<T> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BaseState<$T>()';
}


}

/// @nodoc
class $BaseStateCopyWith<T,$Res>  {
$BaseStateCopyWith(BaseState<T> _, $Res Function(BaseState<T>) __);
}


/// Adds pattern-matching-related methods to [BaseState].
extension BaseStatePatterns<T> on BaseState<T> {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BaseStateInitial<T> value)?  initial,TResult Function( BaseStateLoading<T> value)?  loading,TResult Function( BaseStateProgress<T> value)?  progress,TResult Function( BaseStateDismissLoading<T> value)?  dismissLoading,TResult Function( BaseStateNoDataFound<T> value)?  noDataFound,TResult Function( BaseStateNoInternetConnection<T> value)?  noInternetConnection,TResult Function( BaseStateInternalServerError<T> value)?  internalServerError,TResult Function( BaseStateFailure<T> value)?  failure,TResult Function( BaseStateNotAuthorize<T> value)?  notAuthorize,TResult Function( BaseStateSavedOrUpdatedSuccessfully<T> value)?  savedOrUpdatedSuccessfully,TResult Function( BaseStateLoadedSuccessfully<T> value)?  loadedSuccessfully,TResult Function( BaseStateListForMapLoadedSuccessfully<T> value)?  listForMapLoadedSuccessfully,TResult Function( BaseStateListLoadedSuccessfully<T> value)?  listLoadedSuccessfully,TResult Function( BaseStateCountLoadedSuccessfully<T> value)?  countLoadedSuccessfully,TResult Function( BaseStateFeatured<T> value)?  featured,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BaseStateInitial() when initial != null:
return initial(_that);case BaseStateLoading() when loading != null:
return loading(_that);case BaseStateProgress() when progress != null:
return progress(_that);case BaseStateDismissLoading() when dismissLoading != null:
return dismissLoading(_that);case BaseStateNoDataFound() when noDataFound != null:
return noDataFound(_that);case BaseStateNoInternetConnection() when noInternetConnection != null:
return noInternetConnection(_that);case BaseStateInternalServerError() when internalServerError != null:
return internalServerError(_that);case BaseStateFailure() when failure != null:
return failure(_that);case BaseStateNotAuthorize() when notAuthorize != null:
return notAuthorize(_that);case BaseStateSavedOrUpdatedSuccessfully() when savedOrUpdatedSuccessfully != null:
return savedOrUpdatedSuccessfully(_that);case BaseStateLoadedSuccessfully() when loadedSuccessfully != null:
return loadedSuccessfully(_that);case BaseStateListForMapLoadedSuccessfully() when listForMapLoadedSuccessfully != null:
return listForMapLoadedSuccessfully(_that);case BaseStateListLoadedSuccessfully() when listLoadedSuccessfully != null:
return listLoadedSuccessfully(_that);case BaseStateCountLoadedSuccessfully() when countLoadedSuccessfully != null:
return countLoadedSuccessfully(_that);case BaseStateFeatured() when featured != null:
return featured(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BaseStateInitial<T> value)  initial,required TResult Function( BaseStateLoading<T> value)  loading,required TResult Function( BaseStateProgress<T> value)  progress,required TResult Function( BaseStateDismissLoading<T> value)  dismissLoading,required TResult Function( BaseStateNoDataFound<T> value)  noDataFound,required TResult Function( BaseStateNoInternetConnection<T> value)  noInternetConnection,required TResult Function( BaseStateInternalServerError<T> value)  internalServerError,required TResult Function( BaseStateFailure<T> value)  failure,required TResult Function( BaseStateNotAuthorize<T> value)  notAuthorize,required TResult Function( BaseStateSavedOrUpdatedSuccessfully<T> value)  savedOrUpdatedSuccessfully,required TResult Function( BaseStateLoadedSuccessfully<T> value)  loadedSuccessfully,required TResult Function( BaseStateListForMapLoadedSuccessfully<T> value)  listForMapLoadedSuccessfully,required TResult Function( BaseStateListLoadedSuccessfully<T> value)  listLoadedSuccessfully,required TResult Function( BaseStateCountLoadedSuccessfully<T> value)  countLoadedSuccessfully,required TResult Function( BaseStateFeatured<T> value)  featured,}){
final _that = this;
switch (_that) {
case BaseStateInitial():
return initial(_that);case BaseStateLoading():
return loading(_that);case BaseStateProgress():
return progress(_that);case BaseStateDismissLoading():
return dismissLoading(_that);case BaseStateNoDataFound():
return noDataFound(_that);case BaseStateNoInternetConnection():
return noInternetConnection(_that);case BaseStateInternalServerError():
return internalServerError(_that);case BaseStateFailure():
return failure(_that);case BaseStateNotAuthorize():
return notAuthorize(_that);case BaseStateSavedOrUpdatedSuccessfully():
return savedOrUpdatedSuccessfully(_that);case BaseStateLoadedSuccessfully():
return loadedSuccessfully(_that);case BaseStateListForMapLoadedSuccessfully():
return listForMapLoadedSuccessfully(_that);case BaseStateListLoadedSuccessfully():
return listLoadedSuccessfully(_that);case BaseStateCountLoadedSuccessfully():
return countLoadedSuccessfully(_that);case BaseStateFeatured():
return featured(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BaseStateInitial<T> value)?  initial,TResult? Function( BaseStateLoading<T> value)?  loading,TResult? Function( BaseStateProgress<T> value)?  progress,TResult? Function( BaseStateDismissLoading<T> value)?  dismissLoading,TResult? Function( BaseStateNoDataFound<T> value)?  noDataFound,TResult? Function( BaseStateNoInternetConnection<T> value)?  noInternetConnection,TResult? Function( BaseStateInternalServerError<T> value)?  internalServerError,TResult? Function( BaseStateFailure<T> value)?  failure,TResult? Function( BaseStateNotAuthorize<T> value)?  notAuthorize,TResult? Function( BaseStateSavedOrUpdatedSuccessfully<T> value)?  savedOrUpdatedSuccessfully,TResult? Function( BaseStateLoadedSuccessfully<T> value)?  loadedSuccessfully,TResult? Function( BaseStateListForMapLoadedSuccessfully<T> value)?  listForMapLoadedSuccessfully,TResult? Function( BaseStateListLoadedSuccessfully<T> value)?  listLoadedSuccessfully,TResult? Function( BaseStateCountLoadedSuccessfully<T> value)?  countLoadedSuccessfully,TResult? Function( BaseStateFeatured<T> value)?  featured,}){
final _that = this;
switch (_that) {
case BaseStateInitial() when initial != null:
return initial(_that);case BaseStateLoading() when loading != null:
return loading(_that);case BaseStateProgress() when progress != null:
return progress(_that);case BaseStateDismissLoading() when dismissLoading != null:
return dismissLoading(_that);case BaseStateNoDataFound() when noDataFound != null:
return noDataFound(_that);case BaseStateNoInternetConnection() when noInternetConnection != null:
return noInternetConnection(_that);case BaseStateInternalServerError() when internalServerError != null:
return internalServerError(_that);case BaseStateFailure() when failure != null:
return failure(_that);case BaseStateNotAuthorize() when notAuthorize != null:
return notAuthorize(_that);case BaseStateSavedOrUpdatedSuccessfully() when savedOrUpdatedSuccessfully != null:
return savedOrUpdatedSuccessfully(_that);case BaseStateLoadedSuccessfully() when loadedSuccessfully != null:
return loadedSuccessfully(_that);case BaseStateListForMapLoadedSuccessfully() when listForMapLoadedSuccessfully != null:
return listForMapLoadedSuccessfully(_that);case BaseStateListLoadedSuccessfully() when listLoadedSuccessfully != null:
return listLoadedSuccessfully(_that);case BaseStateCountLoadedSuccessfully() when countLoadedSuccessfully != null:
return countLoadedSuccessfully(_that);case BaseStateFeatured() when featured != null:
return featured(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( int progress)?  progress,TResult Function()?  dismissLoading,TResult Function()?  noDataFound,TResult Function()?  noInternetConnection,TResult Function( String error)?  internalServerError,TResult Function( String error)?  failure,TResult Function( String error)?  notAuthorize,TResult Function( T? data,  String? response)?  savedOrUpdatedSuccessfully,TResult Function( T data)?  loadedSuccessfully,TResult Function( List<LocationMapModel<dynamic>> data)?  listForMapLoadedSuccessfully,TResult Function( List<T> data,  int pageSize,  int page,  int total,  bool lastPage)?  listLoadedSuccessfully,TResult Function( int data)?  countLoadedSuccessfully,TResult Function( BaseStateResult baseStateResult)?  featured,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BaseStateInitial() when initial != null:
return initial();case BaseStateLoading() when loading != null:
return loading();case BaseStateProgress() when progress != null:
return progress(_that.progress);case BaseStateDismissLoading() when dismissLoading != null:
return dismissLoading();case BaseStateNoDataFound() when noDataFound != null:
return noDataFound();case BaseStateNoInternetConnection() when noInternetConnection != null:
return noInternetConnection();case BaseStateInternalServerError() when internalServerError != null:
return internalServerError(_that.error);case BaseStateFailure() when failure != null:
return failure(_that.error);case BaseStateNotAuthorize() when notAuthorize != null:
return notAuthorize(_that.error);case BaseStateSavedOrUpdatedSuccessfully() when savedOrUpdatedSuccessfully != null:
return savedOrUpdatedSuccessfully(_that.data,_that.response);case BaseStateLoadedSuccessfully() when loadedSuccessfully != null:
return loadedSuccessfully(_that.data);case BaseStateListForMapLoadedSuccessfully() when listForMapLoadedSuccessfully != null:
return listForMapLoadedSuccessfully(_that.data);case BaseStateListLoadedSuccessfully() when listLoadedSuccessfully != null:
return listLoadedSuccessfully(_that.data,_that.pageSize,_that.page,_that.total,_that.lastPage);case BaseStateCountLoadedSuccessfully() when countLoadedSuccessfully != null:
return countLoadedSuccessfully(_that.data);case BaseStateFeatured() when featured != null:
return featured(_that.baseStateResult);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( int progress)  progress,required TResult Function()  dismissLoading,required TResult Function()  noDataFound,required TResult Function()  noInternetConnection,required TResult Function( String error)  internalServerError,required TResult Function( String error)  failure,required TResult Function( String error)  notAuthorize,required TResult Function( T? data,  String? response)  savedOrUpdatedSuccessfully,required TResult Function( T data)  loadedSuccessfully,required TResult Function( List<LocationMapModel<dynamic>> data)  listForMapLoadedSuccessfully,required TResult Function( List<T> data,  int pageSize,  int page,  int total,  bool lastPage)  listLoadedSuccessfully,required TResult Function( int data)  countLoadedSuccessfully,required TResult Function( BaseStateResult baseStateResult)  featured,}) {final _that = this;
switch (_that) {
case BaseStateInitial():
return initial();case BaseStateLoading():
return loading();case BaseStateProgress():
return progress(_that.progress);case BaseStateDismissLoading():
return dismissLoading();case BaseStateNoDataFound():
return noDataFound();case BaseStateNoInternetConnection():
return noInternetConnection();case BaseStateInternalServerError():
return internalServerError(_that.error);case BaseStateFailure():
return failure(_that.error);case BaseStateNotAuthorize():
return notAuthorize(_that.error);case BaseStateSavedOrUpdatedSuccessfully():
return savedOrUpdatedSuccessfully(_that.data,_that.response);case BaseStateLoadedSuccessfully():
return loadedSuccessfully(_that.data);case BaseStateListForMapLoadedSuccessfully():
return listForMapLoadedSuccessfully(_that.data);case BaseStateListLoadedSuccessfully():
return listLoadedSuccessfully(_that.data,_that.pageSize,_that.page,_that.total,_that.lastPage);case BaseStateCountLoadedSuccessfully():
return countLoadedSuccessfully(_that.data);case BaseStateFeatured():
return featured(_that.baseStateResult);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( int progress)?  progress,TResult? Function()?  dismissLoading,TResult? Function()?  noDataFound,TResult? Function()?  noInternetConnection,TResult? Function( String error)?  internalServerError,TResult? Function( String error)?  failure,TResult? Function( String error)?  notAuthorize,TResult? Function( T? data,  String? response)?  savedOrUpdatedSuccessfully,TResult? Function( T data)?  loadedSuccessfully,TResult? Function( List<LocationMapModel<dynamic>> data)?  listForMapLoadedSuccessfully,TResult? Function( List<T> data,  int pageSize,  int page,  int total,  bool lastPage)?  listLoadedSuccessfully,TResult? Function( int data)?  countLoadedSuccessfully,TResult? Function( BaseStateResult baseStateResult)?  featured,}) {final _that = this;
switch (_that) {
case BaseStateInitial() when initial != null:
return initial();case BaseStateLoading() when loading != null:
return loading();case BaseStateProgress() when progress != null:
return progress(_that.progress);case BaseStateDismissLoading() when dismissLoading != null:
return dismissLoading();case BaseStateNoDataFound() when noDataFound != null:
return noDataFound();case BaseStateNoInternetConnection() when noInternetConnection != null:
return noInternetConnection();case BaseStateInternalServerError() when internalServerError != null:
return internalServerError(_that.error);case BaseStateFailure() when failure != null:
return failure(_that.error);case BaseStateNotAuthorize() when notAuthorize != null:
return notAuthorize(_that.error);case BaseStateSavedOrUpdatedSuccessfully() when savedOrUpdatedSuccessfully != null:
return savedOrUpdatedSuccessfully(_that.data,_that.response);case BaseStateLoadedSuccessfully() when loadedSuccessfully != null:
return loadedSuccessfully(_that.data);case BaseStateListForMapLoadedSuccessfully() when listForMapLoadedSuccessfully != null:
return listForMapLoadedSuccessfully(_that.data);case BaseStateListLoadedSuccessfully() when listLoadedSuccessfully != null:
return listLoadedSuccessfully(_that.data,_that.pageSize,_that.page,_that.total,_that.lastPage);case BaseStateCountLoadedSuccessfully() when countLoadedSuccessfully != null:
return countLoadedSuccessfully(_that.data);case BaseStateFeatured() when featured != null:
return featured(_that.baseStateResult);case _:
  return null;

}
}

}

/// @nodoc


class BaseStateInitial<T> implements BaseState<T> {
  const BaseStateInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateInitial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BaseState<$T>.initial()';
}


}




/// @nodoc


class BaseStateLoading<T> implements BaseState<T> {
  const BaseStateLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BaseState<$T>.loading()';
}


}




/// @nodoc


class BaseStateProgress<T> implements BaseState<T> {
  const BaseStateProgress({required this.progress});
  

 final  int progress;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateProgressCopyWith<T, BaseStateProgress<T>> get copyWith => _$BaseStateProgressCopyWithImpl<T, BaseStateProgress<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateProgress<T>&&(identical(other.progress, progress) || other.progress == progress));
}


@override
int get hashCode {
    return Object.hash(runtimeType,progress);
}

@override
String toString() {
    return 'BaseState<$T>.progress(progress: $progress)';
}


}

/// @nodoc
abstract mixin class $BaseStateProgressCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateProgressCopyWith(BaseStateProgress<T> value, $Res Function(BaseStateProgress<T>) _then) = _$BaseStateProgressCopyWithImpl;
@useResult
$Res call({
 int progress
});




}
/// @nodoc
class _$BaseStateProgressCopyWithImpl<T,$Res>
    implements $BaseStateProgressCopyWith<T, $Res> {
  _$BaseStateProgressCopyWithImpl(this._self, this._then);

  final BaseStateProgress<T> _self;
  final $Res Function(BaseStateProgress<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? progress = null,}) {
  return _then(BaseStateProgress<T>(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BaseStateDismissLoading<T> implements BaseState<T> {
  const BaseStateDismissLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateDismissLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BaseState<$T>.dismissLoading()';
}


}




/// @nodoc


class BaseStateNoDataFound<T> implements BaseState<T> {
  const BaseStateNoDataFound();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateNoDataFound<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BaseState<$T>.noDataFound()';
}


}




/// @nodoc


class BaseStateNoInternetConnection<T> implements BaseState<T> {
  const BaseStateNoInternetConnection();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateNoInternetConnection<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BaseState<$T>.noInternetConnection()';
}


}




/// @nodoc


class BaseStateInternalServerError<T> implements BaseState<T> {
  const BaseStateInternalServerError({required this.error});
  

 final  String error;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateInternalServerErrorCopyWith<T, BaseStateInternalServerError<T>> get copyWith => _$BaseStateInternalServerErrorCopyWithImpl<T, BaseStateInternalServerError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateInternalServerError<T>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'BaseState<$T>.internalServerError(error: $error)';
}


}

/// @nodoc
abstract mixin class $BaseStateInternalServerErrorCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateInternalServerErrorCopyWith(BaseStateInternalServerError<T> value, $Res Function(BaseStateInternalServerError<T>) _then) = _$BaseStateInternalServerErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$BaseStateInternalServerErrorCopyWithImpl<T,$Res>
    implements $BaseStateInternalServerErrorCopyWith<T, $Res> {
  _$BaseStateInternalServerErrorCopyWithImpl(this._self, this._then);

  final BaseStateInternalServerError<T> _self;
  final $Res Function(BaseStateInternalServerError<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(BaseStateInternalServerError<T>(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BaseStateFailure<T> implements BaseState<T> {
  const BaseStateFailure({required this.error});
  

 final  String error;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateFailureCopyWith<T, BaseStateFailure<T>> get copyWith => _$BaseStateFailureCopyWithImpl<T, BaseStateFailure<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateFailure<T>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'BaseState<$T>.failure(error: $error)';
}


}

/// @nodoc
abstract mixin class $BaseStateFailureCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateFailureCopyWith(BaseStateFailure<T> value, $Res Function(BaseStateFailure<T>) _then) = _$BaseStateFailureCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$BaseStateFailureCopyWithImpl<T,$Res>
    implements $BaseStateFailureCopyWith<T, $Res> {
  _$BaseStateFailureCopyWithImpl(this._self, this._then);

  final BaseStateFailure<T> _self;
  final $Res Function(BaseStateFailure<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(BaseStateFailure<T>(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BaseStateNotAuthorize<T> implements BaseState<T> {
  const BaseStateNotAuthorize({required this.error});
  

 final  String error;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateNotAuthorizeCopyWith<T, BaseStateNotAuthorize<T>> get copyWith => _$BaseStateNotAuthorizeCopyWithImpl<T, BaseStateNotAuthorize<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateNotAuthorize<T>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'BaseState<$T>.notAuthorize(error: $error)';
}


}

/// @nodoc
abstract mixin class $BaseStateNotAuthorizeCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateNotAuthorizeCopyWith(BaseStateNotAuthorize<T> value, $Res Function(BaseStateNotAuthorize<T>) _then) = _$BaseStateNotAuthorizeCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$BaseStateNotAuthorizeCopyWithImpl<T,$Res>
    implements $BaseStateNotAuthorizeCopyWith<T, $Res> {
  _$BaseStateNotAuthorizeCopyWithImpl(this._self, this._then);

  final BaseStateNotAuthorize<T> _self;
  final $Res Function(BaseStateNotAuthorize<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(BaseStateNotAuthorize<T>(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BaseStateSavedOrUpdatedSuccessfully<T> implements BaseState<T> {
  const BaseStateSavedOrUpdatedSuccessfully({this.data, this.response});
  

 final  T? data;
 final  String? response;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateSavedOrUpdatedSuccessfullyCopyWith<T, BaseStateSavedOrUpdatedSuccessfully<T>> get copyWith => _$BaseStateSavedOrUpdatedSuccessfullyCopyWithImpl<T, BaseStateSavedOrUpdatedSuccessfully<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateSavedOrUpdatedSuccessfully<T>&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(data),response);
}

@override
String toString() {
    return 'BaseState<$T>.savedOrUpdatedSuccessfully(data: $data, response: $response)';
}


}

/// @nodoc
abstract mixin class $BaseStateSavedOrUpdatedSuccessfullyCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateSavedOrUpdatedSuccessfullyCopyWith(BaseStateSavedOrUpdatedSuccessfully<T> value, $Res Function(BaseStateSavedOrUpdatedSuccessfully<T>) _then) = _$BaseStateSavedOrUpdatedSuccessfullyCopyWithImpl;
@useResult
$Res call({
 T? data, String? response
});




}
/// @nodoc
class _$BaseStateSavedOrUpdatedSuccessfullyCopyWithImpl<T,$Res>
    implements $BaseStateSavedOrUpdatedSuccessfullyCopyWith<T, $Res> {
  _$BaseStateSavedOrUpdatedSuccessfullyCopyWithImpl(this._self, this._then);

  final BaseStateSavedOrUpdatedSuccessfully<T> _self;
  final $Res Function(BaseStateSavedOrUpdatedSuccessfully<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? response = freezed,}) {
  return _then(BaseStateSavedOrUpdatedSuccessfully<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class BaseStateLoadedSuccessfully<T> implements BaseState<T> {
  const BaseStateLoadedSuccessfully({required this.data});
  

 final  T data;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateLoadedSuccessfullyCopyWith<T, BaseStateLoadedSuccessfully<T>> get copyWith => _$BaseStateLoadedSuccessfullyCopyWithImpl<T, BaseStateLoadedSuccessfully<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateLoadedSuccessfully<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(data));
}

@override
String toString() {
    return 'BaseState<$T>.loadedSuccessfully(data: $data)';
}


}

/// @nodoc
abstract mixin class $BaseStateLoadedSuccessfullyCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateLoadedSuccessfullyCopyWith(BaseStateLoadedSuccessfully<T> value, $Res Function(BaseStateLoadedSuccessfully<T>) _then) = _$BaseStateLoadedSuccessfullyCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$BaseStateLoadedSuccessfullyCopyWithImpl<T,$Res>
    implements $BaseStateLoadedSuccessfullyCopyWith<T, $Res> {
  _$BaseStateLoadedSuccessfullyCopyWithImpl(this._self, this._then);

  final BaseStateLoadedSuccessfully<T> _self;
  final $Res Function(BaseStateLoadedSuccessfully<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(BaseStateLoadedSuccessfully<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class BaseStateListForMapLoadedSuccessfully<T> implements BaseState<T> {
  const BaseStateListForMapLoadedSuccessfully({required  List<LocationMapModel<dynamic>> data}): _data = data;
  

 final  List<LocationMapModel<dynamic>> _data;
 List<LocationMapModel<dynamic>> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateListForMapLoadedSuccessfullyCopyWith<T, BaseStateListForMapLoadedSuccessfully<T>> get copyWith => _$BaseStateListForMapLoadedSuccessfullyCopyWithImpl<T, BaseStateListForMapLoadedSuccessfully<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateListForMapLoadedSuccessfully<T>&&const DeepCollectionEquality().equals(other.data, _data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'BaseState<$T>.listForMapLoadedSuccessfully(data: $data)';
}


}

/// @nodoc
abstract mixin class $BaseStateListForMapLoadedSuccessfullyCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateListForMapLoadedSuccessfullyCopyWith(BaseStateListForMapLoadedSuccessfully<T> value, $Res Function(BaseStateListForMapLoadedSuccessfully<T>) _then) = _$BaseStateListForMapLoadedSuccessfullyCopyWithImpl;
@useResult
$Res call({
 List<LocationMapModel<dynamic>> data
});




}
/// @nodoc
class _$BaseStateListForMapLoadedSuccessfullyCopyWithImpl<T,$Res>
    implements $BaseStateListForMapLoadedSuccessfullyCopyWith<T, $Res> {
  _$BaseStateListForMapLoadedSuccessfullyCopyWithImpl(this._self, this._then);

  final BaseStateListForMapLoadedSuccessfully<T> _self;
  final $Res Function(BaseStateListForMapLoadedSuccessfully<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(BaseStateListForMapLoadedSuccessfully<T>(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<LocationMapModel<dynamic>>,
  ));
}


}

/// @nodoc


class BaseStateListLoadedSuccessfully<T> implements BaseState<T> {
  const BaseStateListLoadedSuccessfully({required  List<T> data, required this.pageSize, required this.page, required this.total, required this.lastPage}): _data = data;
  

 final  List<T> _data;
 List<T> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

 final  int pageSize;
 final  int page;
 final  int total;
 final  bool lastPage;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateListLoadedSuccessfullyCopyWith<T, BaseStateListLoadedSuccessfully<T>> get copyWith => _$BaseStateListLoadedSuccessfullyCopyWithImpl<T, BaseStateListLoadedSuccessfully<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateListLoadedSuccessfully<T>&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.page, page) || other.page == page)&&(identical(other.total, total) || other.total == total)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),pageSize,page,total,lastPage);
}

@override
String toString() {
    return 'BaseState<$T>.listLoadedSuccessfully(data: $data, pageSize: $pageSize, page: $page, total: $total, lastPage: $lastPage)';
}


}

/// @nodoc
abstract mixin class $BaseStateListLoadedSuccessfullyCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateListLoadedSuccessfullyCopyWith(BaseStateListLoadedSuccessfully<T> value, $Res Function(BaseStateListLoadedSuccessfully<T>) _then) = _$BaseStateListLoadedSuccessfullyCopyWithImpl;
@useResult
$Res call({
 List<T> data, int pageSize, int page, int total, bool lastPage
});




}
/// @nodoc
class _$BaseStateListLoadedSuccessfullyCopyWithImpl<T,$Res>
    implements $BaseStateListLoadedSuccessfullyCopyWith<T, $Res> {
  _$BaseStateListLoadedSuccessfullyCopyWithImpl(this._self, this._then);

  final BaseStateListLoadedSuccessfully<T> _self;
  final $Res Function(BaseStateListLoadedSuccessfully<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,Object? pageSize = null,Object? page = null,Object? total = null,Object? lastPage = null,}) {
  return _then(BaseStateListLoadedSuccessfully<T>(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<T>,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class BaseStateCountLoadedSuccessfully<T> implements BaseState<T> {
  const BaseStateCountLoadedSuccessfully({required this.data});
  

 final  int data;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateCountLoadedSuccessfullyCopyWith<T, BaseStateCountLoadedSuccessfully<T>> get copyWith => _$BaseStateCountLoadedSuccessfullyCopyWithImpl<T, BaseStateCountLoadedSuccessfully<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateCountLoadedSuccessfully<T>&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,data);
}

@override
String toString() {
    return 'BaseState<$T>.countLoadedSuccessfully(data: $data)';
}


}

/// @nodoc
abstract mixin class $BaseStateCountLoadedSuccessfullyCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateCountLoadedSuccessfullyCopyWith(BaseStateCountLoadedSuccessfully<T> value, $Res Function(BaseStateCountLoadedSuccessfully<T>) _then) = _$BaseStateCountLoadedSuccessfullyCopyWithImpl;
@useResult
$Res call({
 int data
});




}
/// @nodoc
class _$BaseStateCountLoadedSuccessfullyCopyWithImpl<T,$Res>
    implements $BaseStateCountLoadedSuccessfullyCopyWith<T, $Res> {
  _$BaseStateCountLoadedSuccessfullyCopyWithImpl(this._self, this._then);

  final BaseStateCountLoadedSuccessfully<T> _self;
  final $Res Function(BaseStateCountLoadedSuccessfully<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(BaseStateCountLoadedSuccessfully<T>(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BaseStateFeatured<T> implements BaseState<T> {
  const BaseStateFeatured({required this.baseStateResult});
  

 final  BaseStateResult baseStateResult;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseStateFeaturedCopyWith<T, BaseStateFeatured<T>> get copyWith => _$BaseStateFeaturedCopyWithImpl<T, BaseStateFeatured<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseStateFeatured<T>&&(identical(other.baseStateResult, baseStateResult) || other.baseStateResult == baseStateResult));
}


@override
int get hashCode {
    return Object.hash(runtimeType,baseStateResult);
}

@override
String toString() {
    return 'BaseState<$T>.featured(baseStateResult: $baseStateResult)';
}


}

/// @nodoc
abstract mixin class $BaseStateFeaturedCopyWith<T,$Res> implements $BaseStateCopyWith<T, $Res> {
  factory $BaseStateFeaturedCopyWith(BaseStateFeatured<T> value, $Res Function(BaseStateFeatured<T>) _then) = _$BaseStateFeaturedCopyWithImpl;
@useResult
$Res call({
 BaseStateResult baseStateResult
});




}
/// @nodoc
class _$BaseStateFeaturedCopyWithImpl<T,$Res>
    implements $BaseStateFeaturedCopyWith<T, $Res> {
  _$BaseStateFeaturedCopyWithImpl(this._self, this._then);

  final BaseStateFeatured<T> _self;
  final $Res Function(BaseStateFeatured<T>) _then;

/// Create a copy of BaseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? baseStateResult = null,}) {
  return _then(BaseStateFeatured<T>(
baseStateResult: null == baseStateResult ? _self.baseStateResult : baseStateResult // ignore: cast_nullable_to_non_nullable
as BaseStateResult,
  ));
}


}

// dart format on
