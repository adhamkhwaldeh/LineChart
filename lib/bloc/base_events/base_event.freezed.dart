// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'base_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BaseEvent<T, V> {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BaseEvent<T, V>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BaseEvent<$T, $V>()';
  }
}

/// @nodoc
class $BaseEventCopyWith<T, V, $Res> {
  $BaseEventCopyWith(BaseEvent<T, V> _, $Res Function(BaseEvent<T, V>) __);
}

/// Adds pattern-matching-related methods to [BaseEvent].
extension BaseEventPatterns<T, V> on BaseEvent<T, V> {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(BaseEventLoadList<T, V> value)? loadingList,
    TResult Function(BaseEventLoadDetails<T, V> value)? loadDetails,
    TResult Function(BaseEventLoadPagingList<T, V> value)? loadPagingList,
    TResult Function(BaseEventManage<T, V> value)? manage,
    TResult Function(BaseEventManageForString<T, V> value)? manageForString,
    TResult Function(BaseEventDelete<T, V> value)? delete,
    TResult Function(BaseEventLoadPagingList2<T, V> value)? loadPagingList2,
    TResult Function(BaseEventAuth<T, V> value)? auth,
    TResult Function(BaseEventRefresh<T, V> value)? refresh,
    TResult Function(BaseEventLoadMonitoring<T, V> value)? loadMonitoring,
    TResult Function(BaseEventPollingForMonitoring<T, V> value)?
        pollingForMonitoring,
    TResult Function(BaseEventLoadRemoteMonitoringOnly<T, V> value)?
        loadRemoteMonitoringOnly,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case BaseEventLoadList() when loadingList != null:
        return loadingList(_that);
      case BaseEventLoadDetails() when loadDetails != null:
        return loadDetails(_that);
      case BaseEventLoadPagingList() when loadPagingList != null:
        return loadPagingList(_that);
      case BaseEventManage() when manage != null:
        return manage(_that);
      case BaseEventManageForString() when manageForString != null:
        return manageForString(_that);
      case BaseEventDelete() when delete != null:
        return delete(_that);
      case BaseEventLoadPagingList2() when loadPagingList2 != null:
        return loadPagingList2(_that);
      case BaseEventAuth() when auth != null:
        return auth(_that);
      case BaseEventRefresh() when refresh != null:
        return refresh(_that);
      case BaseEventLoadMonitoring() when loadMonitoring != null:
        return loadMonitoring(_that);
      case BaseEventPollingForMonitoring() when pollingForMonitoring != null:
        return pollingForMonitoring(_that);
      case BaseEventLoadRemoteMonitoringOnly()
          when loadRemoteMonitoringOnly != null:
        return loadRemoteMonitoringOnly(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(BaseEventLoadList<T, V> value) loadingList,
    required TResult Function(BaseEventLoadDetails<T, V> value) loadDetails,
    required TResult Function(BaseEventLoadPagingList<T, V> value)
        loadPagingList,
    required TResult Function(BaseEventManage<T, V> value) manage,
    required TResult Function(BaseEventManageForString<T, V> value)
        manageForString,
    required TResult Function(BaseEventDelete<T, V> value) delete,
    required TResult Function(BaseEventLoadPagingList2<T, V> value)
        loadPagingList2,
    required TResult Function(BaseEventAuth<T, V> value) auth,
    required TResult Function(BaseEventRefresh<T, V> value) refresh,
    required TResult Function(BaseEventLoadMonitoring<T, V> value)
        loadMonitoring,
    required TResult Function(BaseEventPollingForMonitoring<T, V> value)
        pollingForMonitoring,
    required TResult Function(BaseEventLoadRemoteMonitoringOnly<T, V> value)
        loadRemoteMonitoringOnly,
  }) {
    final _that = this;
    switch (_that) {
      case BaseEventLoadList():
        return loadingList(_that);
      case BaseEventLoadDetails():
        return loadDetails(_that);
      case BaseEventLoadPagingList():
        return loadPagingList(_that);
      case BaseEventManage():
        return manage(_that);
      case BaseEventManageForString():
        return manageForString(_that);
      case BaseEventDelete():
        return delete(_that);
      case BaseEventLoadPagingList2():
        return loadPagingList2(_that);
      case BaseEventAuth():
        return auth(_that);
      case BaseEventRefresh():
        return refresh(_that);
      case BaseEventLoadMonitoring():
        return loadMonitoring(_that);
      case BaseEventPollingForMonitoring():
        return pollingForMonitoring(_that);
      case BaseEventLoadRemoteMonitoringOnly():
        return loadRemoteMonitoringOnly(_that);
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(BaseEventLoadList<T, V> value)? loadingList,
    TResult? Function(BaseEventLoadDetails<T, V> value)? loadDetails,
    TResult? Function(BaseEventLoadPagingList<T, V> value)? loadPagingList,
    TResult? Function(BaseEventManage<T, V> value)? manage,
    TResult? Function(BaseEventManageForString<T, V> value)? manageForString,
    TResult? Function(BaseEventDelete<T, V> value)? delete,
    TResult? Function(BaseEventLoadPagingList2<T, V> value)? loadPagingList2,
    TResult? Function(BaseEventAuth<T, V> value)? auth,
    TResult? Function(BaseEventRefresh<T, V> value)? refresh,
    TResult? Function(BaseEventLoadMonitoring<T, V> value)? loadMonitoring,
    TResult? Function(BaseEventPollingForMonitoring<T, V> value)?
        pollingForMonitoring,
    TResult? Function(BaseEventLoadRemoteMonitoringOnly<T, V> value)?
        loadRemoteMonitoringOnly,
  }) {
    final _that = this;
    switch (_that) {
      case BaseEventLoadList() when loadingList != null:
        return loadingList(_that);
      case BaseEventLoadDetails() when loadDetails != null:
        return loadDetails(_that);
      case BaseEventLoadPagingList() when loadPagingList != null:
        return loadPagingList(_that);
      case BaseEventManage() when manage != null:
        return manage(_that);
      case BaseEventManageForString() when manageForString != null:
        return manageForString(_that);
      case BaseEventDelete() when delete != null:
        return delete(_that);
      case BaseEventLoadPagingList2() when loadPagingList2 != null:
        return loadPagingList2(_that);
      case BaseEventAuth() when auth != null:
        return auth(_that);
      case BaseEventRefresh() when refresh != null:
        return refresh(_that);
      case BaseEventLoadMonitoring() when loadMonitoring != null:
        return loadMonitoring(_that);
      case BaseEventPollingForMonitoring() when pollingForMonitoring != null:
        return pollingForMonitoring(_that);
      case BaseEventLoadRemoteMonitoringOnly()
          when loadRemoteMonitoringOnly != null:
        return loadRemoteMonitoringOnly(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(dynamic payload)? loadingList,
    TResult Function(String id)? loadDetails,
    TResult Function(V filter)? loadPagingList,
    TResult Function(T model)? manage,
    TResult Function(T model)? manageForString,
    TResult Function(T model)? delete,
    TResult Function(int page, int limit)? loadPagingList2,
    TResult Function(String email)? auth,
    TResult Function(String refresh_token)? refresh,
    TResult Function(MonitoringFilterModel filter)? loadMonitoring,
    TResult Function(MonitoringFilterModel filter)? pollingForMonitoring,
    TResult Function(MonitoringFilterModel filter)? loadRemoteMonitoringOnly,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case BaseEventLoadList() when loadingList != null:
        return loadingList(_that.payload);
      case BaseEventLoadDetails() when loadDetails != null:
        return loadDetails(_that.id);
      case BaseEventLoadPagingList() when loadPagingList != null:
        return loadPagingList(_that.filter);
      case BaseEventManage() when manage != null:
        return manage(_that.model);
      case BaseEventManageForString() when manageForString != null:
        return manageForString(_that.model);
      case BaseEventDelete() when delete != null:
        return delete(_that.model);
      case BaseEventLoadPagingList2() when loadPagingList2 != null:
        return loadPagingList2(_that.page, _that.limit);
      case BaseEventAuth() when auth != null:
        return auth(_that.email);
      case BaseEventRefresh() when refresh != null:
        return refresh(_that.refresh_token);
      case BaseEventLoadMonitoring() when loadMonitoring != null:
        return loadMonitoring(_that.filter);
      case BaseEventPollingForMonitoring() when pollingForMonitoring != null:
        return pollingForMonitoring(_that.filter);
      case BaseEventLoadRemoteMonitoringOnly()
          when loadRemoteMonitoringOnly != null:
        return loadRemoteMonitoringOnly(_that.filter);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(dynamic payload) loadingList,
    required TResult Function(String id) loadDetails,
    required TResult Function(V filter) loadPagingList,
    required TResult Function(T model) manage,
    required TResult Function(T model) manageForString,
    required TResult Function(T model) delete,
    required TResult Function(int page, int limit) loadPagingList2,
    required TResult Function(String email) auth,
    required TResult Function(String refresh_token) refresh,
    required TResult Function(MonitoringFilterModel filter) loadMonitoring,
    required TResult Function(MonitoringFilterModel filter)
        pollingForMonitoring,
    required TResult Function(MonitoringFilterModel filter)
        loadRemoteMonitoringOnly,
  }) {
    final _that = this;
    switch (_that) {
      case BaseEventLoadList():
        return loadingList(_that.payload);
      case BaseEventLoadDetails():
        return loadDetails(_that.id);
      case BaseEventLoadPagingList():
        return loadPagingList(_that.filter);
      case BaseEventManage():
        return manage(_that.model);
      case BaseEventManageForString():
        return manageForString(_that.model);
      case BaseEventDelete():
        return delete(_that.model);
      case BaseEventLoadPagingList2():
        return loadPagingList2(_that.page, _that.limit);
      case BaseEventAuth():
        return auth(_that.email);
      case BaseEventRefresh():
        return refresh(_that.refresh_token);
      case BaseEventLoadMonitoring():
        return loadMonitoring(_that.filter);
      case BaseEventPollingForMonitoring():
        return pollingForMonitoring(_that.filter);
      case BaseEventLoadRemoteMonitoringOnly():
        return loadRemoteMonitoringOnly(_that.filter);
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(dynamic payload)? loadingList,
    TResult? Function(String id)? loadDetails,
    TResult? Function(V filter)? loadPagingList,
    TResult? Function(T model)? manage,
    TResult? Function(T model)? manageForString,
    TResult? Function(T model)? delete,
    TResult? Function(int page, int limit)? loadPagingList2,
    TResult? Function(String email)? auth,
    TResult? Function(String refresh_token)? refresh,
    TResult? Function(MonitoringFilterModel filter)? loadMonitoring,
    TResult? Function(MonitoringFilterModel filter)? pollingForMonitoring,
    TResult? Function(MonitoringFilterModel filter)? loadRemoteMonitoringOnly,
  }) {
    final _that = this;
    switch (_that) {
      case BaseEventLoadList() when loadingList != null:
        return loadingList(_that.payload);
      case BaseEventLoadDetails() when loadDetails != null:
        return loadDetails(_that.id);
      case BaseEventLoadPagingList() when loadPagingList != null:
        return loadPagingList(_that.filter);
      case BaseEventManage() when manage != null:
        return manage(_that.model);
      case BaseEventManageForString() when manageForString != null:
        return manageForString(_that.model);
      case BaseEventDelete() when delete != null:
        return delete(_that.model);
      case BaseEventLoadPagingList2() when loadPagingList2 != null:
        return loadPagingList2(_that.page, _that.limit);
      case BaseEventAuth() when auth != null:
        return auth(_that.email);
      case BaseEventRefresh() when refresh != null:
        return refresh(_that.refresh_token);
      case BaseEventLoadMonitoring() when loadMonitoring != null:
        return loadMonitoring(_that.filter);
      case BaseEventPollingForMonitoring() when pollingForMonitoring != null:
        return pollingForMonitoring(_that.filter);
      case BaseEventLoadRemoteMonitoringOnly()
          when loadRemoteMonitoringOnly != null:
        return loadRemoteMonitoringOnly(_that.filter);
      case _:
        return null;
    }
  }
}

/// @nodoc

class BaseEventLoadList<T, V> implements BaseEvent<T, V> {
  const BaseEventLoadList([this.payload = null]);

  @JsonKey()
  final dynamic payload;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventLoadListCopyWith<T, V, BaseEventLoadList<T, V>> get copyWith =>
      _$BaseEventLoadListCopyWithImpl<T, V, BaseEventLoadList<T, V>>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventLoadList<T, V> &&
            const DeepCollectionEquality().equals(other.payload, payload));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(payload));

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.loadingList(payload: $payload)';
  }
}

/// @nodoc
abstract mixin class $BaseEventLoadListCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventLoadListCopyWith(BaseEventLoadList<T, V> value,
          $Res Function(BaseEventLoadList<T, V>) _then) =
      _$BaseEventLoadListCopyWithImpl;
  @useResult
  $Res call({dynamic payload});
}

/// @nodoc
class _$BaseEventLoadListCopyWithImpl<T, V, $Res>
    implements $BaseEventLoadListCopyWith<T, V, $Res> {
  _$BaseEventLoadListCopyWithImpl(this._self, this._then);

  final BaseEventLoadList<T, V> _self;
  final $Res Function(BaseEventLoadList<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? payload = freezed,
  }) {
    return _then(BaseEventLoadList<T, V>(
      freezed == payload
          ? _self.payload
          : payload // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc

class BaseEventLoadDetails<T, V> implements BaseEvent<T, V> {
  const BaseEventLoadDetails(this.id);

  final String id;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventLoadDetailsCopyWith<T, V, BaseEventLoadDetails<T, V>>
      get copyWith =>
          _$BaseEventLoadDetailsCopyWithImpl<T, V, BaseEventLoadDetails<T, V>>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventLoadDetails<T, V> &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.loadDetails(id: $id)';
  }
}

/// @nodoc
abstract mixin class $BaseEventLoadDetailsCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventLoadDetailsCopyWith(BaseEventLoadDetails<T, V> value,
          $Res Function(BaseEventLoadDetails<T, V>) _then) =
      _$BaseEventLoadDetailsCopyWithImpl;
  @useResult
  $Res call({String id});
}

/// @nodoc
class _$BaseEventLoadDetailsCopyWithImpl<T, V, $Res>
    implements $BaseEventLoadDetailsCopyWith<T, V, $Res> {
  _$BaseEventLoadDetailsCopyWithImpl(this._self, this._then);

  final BaseEventLoadDetails<T, V> _self;
  final $Res Function(BaseEventLoadDetails<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(BaseEventLoadDetails<T, V>(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class BaseEventLoadPagingList<T, V> implements BaseEvent<T, V> {
  const BaseEventLoadPagingList(this.filter);

  final V filter;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventLoadPagingListCopyWith<T, V, BaseEventLoadPagingList<T, V>>
      get copyWith => _$BaseEventLoadPagingListCopyWithImpl<T, V,
          BaseEventLoadPagingList<T, V>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventLoadPagingList<T, V> &&
            const DeepCollectionEquality().equals(other.filter, filter));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(filter));

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.loadPagingList(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $BaseEventLoadPagingListCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventLoadPagingListCopyWith(BaseEventLoadPagingList<T, V> value,
          $Res Function(BaseEventLoadPagingList<T, V>) _then) =
      _$BaseEventLoadPagingListCopyWithImpl;
  @useResult
  $Res call({V filter});
}

/// @nodoc
class _$BaseEventLoadPagingListCopyWithImpl<T, V, $Res>
    implements $BaseEventLoadPagingListCopyWith<T, V, $Res> {
  _$BaseEventLoadPagingListCopyWithImpl(this._self, this._then);

  final BaseEventLoadPagingList<T, V> _self;
  final $Res Function(BaseEventLoadPagingList<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = freezed,
  }) {
    return _then(BaseEventLoadPagingList<T, V>(
      freezed == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as V,
    ));
  }
}

/// @nodoc

class BaseEventManage<T, V> implements BaseEvent<T, V> {
  const BaseEventManage(this.model);

  final T model;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventManageCopyWith<T, V, BaseEventManage<T, V>> get copyWith =>
      _$BaseEventManageCopyWithImpl<T, V, BaseEventManage<T, V>>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventManage<T, V> &&
            const DeepCollectionEquality().equals(other.model, model));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(model));

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.manage(model: $model)';
  }
}

/// @nodoc
abstract mixin class $BaseEventManageCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventManageCopyWith(BaseEventManage<T, V> value,
          $Res Function(BaseEventManage<T, V>) _then) =
      _$BaseEventManageCopyWithImpl;
  @useResult
  $Res call({T model});
}

/// @nodoc
class _$BaseEventManageCopyWithImpl<T, V, $Res>
    implements $BaseEventManageCopyWith<T, V, $Res> {
  _$BaseEventManageCopyWithImpl(this._self, this._then);

  final BaseEventManage<T, V> _self;
  final $Res Function(BaseEventManage<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? model = freezed,
  }) {
    return _then(BaseEventManage<T, V>(
      freezed == model
          ? _self.model
          : model // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class BaseEventManageForString<T, V> implements BaseEvent<T, V> {
  const BaseEventManageForString(this.model);

  final T model;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventManageForStringCopyWith<T, V, BaseEventManageForString<T, V>>
      get copyWith => _$BaseEventManageForStringCopyWithImpl<T, V,
          BaseEventManageForString<T, V>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventManageForString<T, V> &&
            const DeepCollectionEquality().equals(other.model, model));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(model));

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.manageForString(model: $model)';
  }
}

/// @nodoc
abstract mixin class $BaseEventManageForStringCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventManageForStringCopyWith(
          BaseEventManageForString<T, V> value,
          $Res Function(BaseEventManageForString<T, V>) _then) =
      _$BaseEventManageForStringCopyWithImpl;
  @useResult
  $Res call({T model});
}

/// @nodoc
class _$BaseEventManageForStringCopyWithImpl<T, V, $Res>
    implements $BaseEventManageForStringCopyWith<T, V, $Res> {
  _$BaseEventManageForStringCopyWithImpl(this._self, this._then);

  final BaseEventManageForString<T, V> _self;
  final $Res Function(BaseEventManageForString<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? model = freezed,
  }) {
    return _then(BaseEventManageForString<T, V>(
      freezed == model
          ? _self.model
          : model // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class BaseEventDelete<T, V> implements BaseEvent<T, V> {
  const BaseEventDelete(this.model);

  final T model;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventDeleteCopyWith<T, V, BaseEventDelete<T, V>> get copyWith =>
      _$BaseEventDeleteCopyWithImpl<T, V, BaseEventDelete<T, V>>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventDelete<T, V> &&
            const DeepCollectionEquality().equals(other.model, model));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(model));

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.delete(model: $model)';
  }
}

/// @nodoc
abstract mixin class $BaseEventDeleteCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventDeleteCopyWith(BaseEventDelete<T, V> value,
          $Res Function(BaseEventDelete<T, V>) _then) =
      _$BaseEventDeleteCopyWithImpl;
  @useResult
  $Res call({T model});
}

/// @nodoc
class _$BaseEventDeleteCopyWithImpl<T, V, $Res>
    implements $BaseEventDeleteCopyWith<T, V, $Res> {
  _$BaseEventDeleteCopyWithImpl(this._self, this._then);

  final BaseEventDelete<T, V> _self;
  final $Res Function(BaseEventDelete<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? model = freezed,
  }) {
    return _then(BaseEventDelete<T, V>(
      freezed == model
          ? _self.model
          : model // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class BaseEventLoadPagingList2<T, V> implements BaseEvent<T, V> {
  const BaseEventLoadPagingList2(this.page, this.limit);

  final int page;
  final int limit;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventLoadPagingList2CopyWith<T, V, BaseEventLoadPagingList2<T, V>>
      get copyWith => _$BaseEventLoadPagingList2CopyWithImpl<T, V,
          BaseEventLoadPagingList2<T, V>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventLoadPagingList2<T, V> &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, limit);

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.loadPagingList2(page: $page, limit: $limit)';
  }
}

/// @nodoc
abstract mixin class $BaseEventLoadPagingList2CopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventLoadPagingList2CopyWith(
          BaseEventLoadPagingList2<T, V> value,
          $Res Function(BaseEventLoadPagingList2<T, V>) _then) =
      _$BaseEventLoadPagingList2CopyWithImpl;
  @useResult
  $Res call({int page, int limit});
}

/// @nodoc
class _$BaseEventLoadPagingList2CopyWithImpl<T, V, $Res>
    implements $BaseEventLoadPagingList2CopyWith<T, V, $Res> {
  _$BaseEventLoadPagingList2CopyWithImpl(this._self, this._then);

  final BaseEventLoadPagingList2<T, V> _self;
  final $Res Function(BaseEventLoadPagingList2<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? limit = null,
  }) {
    return _then(BaseEventLoadPagingList2<T, V>(
      null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      null == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class BaseEventAuth<T, V> implements BaseEvent<T, V> {
  const BaseEventAuth(this.email);

  final String email;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventAuthCopyWith<T, V, BaseEventAuth<T, V>> get copyWith =>
      _$BaseEventAuthCopyWithImpl<T, V, BaseEventAuth<T, V>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventAuth<T, V> &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.auth(email: $email)';
  }
}

/// @nodoc
abstract mixin class $BaseEventAuthCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventAuthCopyWith(
          BaseEventAuth<T, V> value, $Res Function(BaseEventAuth<T, V>) _then) =
      _$BaseEventAuthCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$BaseEventAuthCopyWithImpl<T, V, $Res>
    implements $BaseEventAuthCopyWith<T, V, $Res> {
  _$BaseEventAuthCopyWithImpl(this._self, this._then);

  final BaseEventAuth<T, V> _self;
  final $Res Function(BaseEventAuth<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(BaseEventAuth<T, V>(
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class BaseEventRefresh<T, V> implements BaseEvent<T, V> {
  const BaseEventRefresh(this.refresh_token);

  final String refresh_token;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventRefreshCopyWith<T, V, BaseEventRefresh<T, V>> get copyWith =>
      _$BaseEventRefreshCopyWithImpl<T, V, BaseEventRefresh<T, V>>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventRefresh<T, V> &&
            (identical(other.refresh_token, refresh_token) ||
                other.refresh_token == refresh_token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, refresh_token);

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.refresh(refresh_token: $refresh_token)';
  }
}

/// @nodoc
abstract mixin class $BaseEventRefreshCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventRefreshCopyWith(BaseEventRefresh<T, V> value,
          $Res Function(BaseEventRefresh<T, V>) _then) =
      _$BaseEventRefreshCopyWithImpl;
  @useResult
  $Res call({String refresh_token});
}

/// @nodoc
class _$BaseEventRefreshCopyWithImpl<T, V, $Res>
    implements $BaseEventRefreshCopyWith<T, V, $Res> {
  _$BaseEventRefreshCopyWithImpl(this._self, this._then);

  final BaseEventRefresh<T, V> _self;
  final $Res Function(BaseEventRefresh<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? refresh_token = null,
  }) {
    return _then(BaseEventRefresh<T, V>(
      null == refresh_token
          ? _self.refresh_token
          : refresh_token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class BaseEventLoadMonitoring<T, V> implements BaseEvent<T, V> {
  const BaseEventLoadMonitoring(this.filter);

  final MonitoringFilterModel filter;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventLoadMonitoringCopyWith<T, V, BaseEventLoadMonitoring<T, V>>
      get copyWith => _$BaseEventLoadMonitoringCopyWithImpl<T, V,
          BaseEventLoadMonitoring<T, V>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventLoadMonitoring<T, V> &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.loadMonitoring(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $BaseEventLoadMonitoringCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventLoadMonitoringCopyWith(BaseEventLoadMonitoring<T, V> value,
          $Res Function(BaseEventLoadMonitoring<T, V>) _then) =
      _$BaseEventLoadMonitoringCopyWithImpl;
  @useResult
  $Res call({MonitoringFilterModel filter});

  $MonitoringFilterModelCopyWith<$Res> get filter;
}

/// @nodoc
class _$BaseEventLoadMonitoringCopyWithImpl<T, V, $Res>
    implements $BaseEventLoadMonitoringCopyWith<T, V, $Res> {
  _$BaseEventLoadMonitoringCopyWithImpl(this._self, this._then);

  final BaseEventLoadMonitoring<T, V> _self;
  final $Res Function(BaseEventLoadMonitoring<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = null,
  }) {
    return _then(BaseEventLoadMonitoring<T, V>(
      null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as MonitoringFilterModel,
    ));
  }

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MonitoringFilterModelCopyWith<$Res> get filter {
    return $MonitoringFilterModelCopyWith<$Res>(_self.filter, (value) {
      return _then(_self.copyWith(filter: value));
    });
  }
}

/// @nodoc

class BaseEventPollingForMonitoring<T, V> implements BaseEvent<T, V> {
  const BaseEventPollingForMonitoring(this.filter);

  final MonitoringFilterModel filter;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventPollingForMonitoringCopyWith<T, V,
          BaseEventPollingForMonitoring<T, V>>
      get copyWith => _$BaseEventPollingForMonitoringCopyWithImpl<T, V,
          BaseEventPollingForMonitoring<T, V>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventPollingForMonitoring<T, V> &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.pollingForMonitoring(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $BaseEventPollingForMonitoringCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventPollingForMonitoringCopyWith(
          BaseEventPollingForMonitoring<T, V> value,
          $Res Function(BaseEventPollingForMonitoring<T, V>) _then) =
      _$BaseEventPollingForMonitoringCopyWithImpl;
  @useResult
  $Res call({MonitoringFilterModel filter});

  $MonitoringFilterModelCopyWith<$Res> get filter;
}

/// @nodoc
class _$BaseEventPollingForMonitoringCopyWithImpl<T, V, $Res>
    implements $BaseEventPollingForMonitoringCopyWith<T, V, $Res> {
  _$BaseEventPollingForMonitoringCopyWithImpl(this._self, this._then);

  final BaseEventPollingForMonitoring<T, V> _self;
  final $Res Function(BaseEventPollingForMonitoring<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = null,
  }) {
    return _then(BaseEventPollingForMonitoring<T, V>(
      null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as MonitoringFilterModel,
    ));
  }

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MonitoringFilterModelCopyWith<$Res> get filter {
    return $MonitoringFilterModelCopyWith<$Res>(_self.filter, (value) {
      return _then(_self.copyWith(filter: value));
    });
  }
}

/// @nodoc

class BaseEventLoadRemoteMonitoringOnly<T, V> implements BaseEvent<T, V> {
  const BaseEventLoadRemoteMonitoringOnly(this.filter);

  final MonitoringFilterModel filter;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BaseEventLoadRemoteMonitoringOnlyCopyWith<T, V,
          BaseEventLoadRemoteMonitoringOnly<T, V>>
      get copyWith => _$BaseEventLoadRemoteMonitoringOnlyCopyWithImpl<T, V,
          BaseEventLoadRemoteMonitoringOnly<T, V>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BaseEventLoadRemoteMonitoringOnly<T, V> &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'BaseEvent<$T, $V>.loadRemoteMonitoringOnly(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $BaseEventLoadRemoteMonitoringOnlyCopyWith<T, V, $Res>
    implements $BaseEventCopyWith<T, V, $Res> {
  factory $BaseEventLoadRemoteMonitoringOnlyCopyWith(
          BaseEventLoadRemoteMonitoringOnly<T, V> value,
          $Res Function(BaseEventLoadRemoteMonitoringOnly<T, V>) _then) =
      _$BaseEventLoadRemoteMonitoringOnlyCopyWithImpl;
  @useResult
  $Res call({MonitoringFilterModel filter});

  $MonitoringFilterModelCopyWith<$Res> get filter;
}

/// @nodoc
class _$BaseEventLoadRemoteMonitoringOnlyCopyWithImpl<T, V, $Res>
    implements $BaseEventLoadRemoteMonitoringOnlyCopyWith<T, V, $Res> {
  _$BaseEventLoadRemoteMonitoringOnlyCopyWithImpl(this._self, this._then);

  final BaseEventLoadRemoteMonitoringOnly<T, V> _self;
  final $Res Function(BaseEventLoadRemoteMonitoringOnly<T, V>) _then;

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = null,
  }) {
    return _then(BaseEventLoadRemoteMonitoringOnly<T, V>(
      null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as MonitoringFilterModel,
    ));
  }

  /// Create a copy of BaseEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MonitoringFilterModelCopyWith<$Res> get filter {
    return $MonitoringFilterModelCopyWith<$Res>(_self.filter, (value) {
      return _then(_self.copyWith(filter: value));
    });
  }
}

// dart format on
