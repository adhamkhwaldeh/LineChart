// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monitoring_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MonitoringEvent {
  MonitoringFilterModel get filter;

  /// Create a copy of MonitoringEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MonitoringEventCopyWith<MonitoringEvent> get copyWith =>
      _$MonitoringEventCopyWithImpl<MonitoringEvent>(
          this as MonitoringEvent, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MonitoringEvent &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'MonitoringEvent(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $MonitoringEventCopyWith<$Res> {
  factory $MonitoringEventCopyWith(
          MonitoringEvent value, $Res Function(MonitoringEvent) _then) =
      _$MonitoringEventCopyWithImpl;
  @useResult
  $Res call({MonitoringFilterModel filter});
}

/// @nodoc
class _$MonitoringEventCopyWithImpl<$Res>
    implements $MonitoringEventCopyWith<$Res> {
  _$MonitoringEventCopyWithImpl(this._self, this._then);

  final MonitoringEvent _self;
  final $Res Function(MonitoringEvent) _then;

  /// Create a copy of MonitoringEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filter = null,
  }) {
    return _then(_self.copyWith(
      filter: null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as MonitoringFilterModel,
    ));
  }
}

/// Adds pattern-matching-related methods to [MonitoringEvent].
extension MonitoringEventPatterns on MonitoringEvent {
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
    TResult Function(MonitoringEventLoadMonitoring value)? loadMonitoring,
    TResult Function(MonitoringEventPollingForMonitoring value)?
        pollingForMonitoring,
    TResult Function(MonitoringEventLoadRemoteMonitoringOnly value)?
        loadRemoteMonitoringOnly,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case MonitoringEventLoadMonitoring() when loadMonitoring != null:
        return loadMonitoring(_that);
      case MonitoringEventPollingForMonitoring()
          when pollingForMonitoring != null:
        return pollingForMonitoring(_that);
      case MonitoringEventLoadRemoteMonitoringOnly()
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
    required TResult Function(MonitoringEventLoadMonitoring value)
        loadMonitoring,
    required TResult Function(MonitoringEventPollingForMonitoring value)
        pollingForMonitoring,
    required TResult Function(MonitoringEventLoadRemoteMonitoringOnly value)
        loadRemoteMonitoringOnly,
  }) {
    final _that = this;
    switch (_that) {
      case MonitoringEventLoadMonitoring():
        return loadMonitoring(_that);
      case MonitoringEventPollingForMonitoring():
        return pollingForMonitoring(_that);
      case MonitoringEventLoadRemoteMonitoringOnly():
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
    TResult? Function(MonitoringEventLoadMonitoring value)? loadMonitoring,
    TResult? Function(MonitoringEventPollingForMonitoring value)?
        pollingForMonitoring,
    TResult? Function(MonitoringEventLoadRemoteMonitoringOnly value)?
        loadRemoteMonitoringOnly,
  }) {
    final _that = this;
    switch (_that) {
      case MonitoringEventLoadMonitoring() when loadMonitoring != null:
        return loadMonitoring(_that);
      case MonitoringEventPollingForMonitoring()
          when pollingForMonitoring != null:
        return pollingForMonitoring(_that);
      case MonitoringEventLoadRemoteMonitoringOnly()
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
    TResult Function(MonitoringFilterModel filter)? loadMonitoring,
    TResult Function(MonitoringFilterModel filter)? pollingForMonitoring,
    TResult Function(MonitoringFilterModel filter)? loadRemoteMonitoringOnly,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case MonitoringEventLoadMonitoring() when loadMonitoring != null:
        return loadMonitoring(_that.filter);
      case MonitoringEventPollingForMonitoring()
          when pollingForMonitoring != null:
        return pollingForMonitoring(_that.filter);
      case MonitoringEventLoadRemoteMonitoringOnly()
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
    required TResult Function(MonitoringFilterModel filter) loadMonitoring,
    required TResult Function(MonitoringFilterModel filter)
        pollingForMonitoring,
    required TResult Function(MonitoringFilterModel filter)
        loadRemoteMonitoringOnly,
  }) {
    final _that = this;
    switch (_that) {
      case MonitoringEventLoadMonitoring():
        return loadMonitoring(_that.filter);
      case MonitoringEventPollingForMonitoring():
        return pollingForMonitoring(_that.filter);
      case MonitoringEventLoadRemoteMonitoringOnly():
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
    TResult? Function(MonitoringFilterModel filter)? loadMonitoring,
    TResult? Function(MonitoringFilterModel filter)? pollingForMonitoring,
    TResult? Function(MonitoringFilterModel filter)? loadRemoteMonitoringOnly,
  }) {
    final _that = this;
    switch (_that) {
      case MonitoringEventLoadMonitoring() when loadMonitoring != null:
        return loadMonitoring(_that.filter);
      case MonitoringEventPollingForMonitoring()
          when pollingForMonitoring != null:
        return pollingForMonitoring(_that.filter);
      case MonitoringEventLoadRemoteMonitoringOnly()
          when loadRemoteMonitoringOnly != null:
        return loadRemoteMonitoringOnly(_that.filter);
      case _:
        return null;
    }
  }
}

/// @nodoc

class MonitoringEventLoadMonitoring extends MonitoringEvent {
  MonitoringEventLoadMonitoring(this.filter) : super._();

  @override
  final MonitoringFilterModel filter;

  /// Create a copy of MonitoringEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MonitoringEventLoadMonitoringCopyWith<MonitoringEventLoadMonitoring>
      get copyWith => _$MonitoringEventLoadMonitoringCopyWithImpl<
          MonitoringEventLoadMonitoring>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MonitoringEventLoadMonitoring &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'MonitoringEvent.loadMonitoring(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $MonitoringEventLoadMonitoringCopyWith<$Res>
    implements $MonitoringEventCopyWith<$Res> {
  factory $MonitoringEventLoadMonitoringCopyWith(
          MonitoringEventLoadMonitoring value,
          $Res Function(MonitoringEventLoadMonitoring) _then) =
      _$MonitoringEventLoadMonitoringCopyWithImpl;
  @override
  @useResult
  $Res call({MonitoringFilterModel filter});
}

/// @nodoc
class _$MonitoringEventLoadMonitoringCopyWithImpl<$Res>
    implements $MonitoringEventLoadMonitoringCopyWith<$Res> {
  _$MonitoringEventLoadMonitoringCopyWithImpl(this._self, this._then);

  final MonitoringEventLoadMonitoring _self;
  final $Res Function(MonitoringEventLoadMonitoring) _then;

  /// Create a copy of MonitoringEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = null,
  }) {
    return _then(MonitoringEventLoadMonitoring(
      null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as MonitoringFilterModel,
    ));
  }
}

/// @nodoc

class MonitoringEventPollingForMonitoring extends MonitoringEvent {
  MonitoringEventPollingForMonitoring(this.filter) : super._();

  @override
  final MonitoringFilterModel filter;

  /// Create a copy of MonitoringEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MonitoringEventPollingForMonitoringCopyWith<
          MonitoringEventPollingForMonitoring>
      get copyWith => _$MonitoringEventPollingForMonitoringCopyWithImpl<
          MonitoringEventPollingForMonitoring>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MonitoringEventPollingForMonitoring &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'MonitoringEvent.pollingForMonitoring(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $MonitoringEventPollingForMonitoringCopyWith<$Res>
    implements $MonitoringEventCopyWith<$Res> {
  factory $MonitoringEventPollingForMonitoringCopyWith(
          MonitoringEventPollingForMonitoring value,
          $Res Function(MonitoringEventPollingForMonitoring) _then) =
      _$MonitoringEventPollingForMonitoringCopyWithImpl;
  @override
  @useResult
  $Res call({MonitoringFilterModel filter});
}

/// @nodoc
class _$MonitoringEventPollingForMonitoringCopyWithImpl<$Res>
    implements $MonitoringEventPollingForMonitoringCopyWith<$Res> {
  _$MonitoringEventPollingForMonitoringCopyWithImpl(this._self, this._then);

  final MonitoringEventPollingForMonitoring _self;
  final $Res Function(MonitoringEventPollingForMonitoring) _then;

  /// Create a copy of MonitoringEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = null,
  }) {
    return _then(MonitoringEventPollingForMonitoring(
      null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as MonitoringFilterModel,
    ));
  }
}

/// @nodoc

class MonitoringEventLoadRemoteMonitoringOnly extends MonitoringEvent {
  MonitoringEventLoadRemoteMonitoringOnly(this.filter) : super._();

  @override
  final MonitoringFilterModel filter;

  /// Create a copy of MonitoringEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MonitoringEventLoadRemoteMonitoringOnlyCopyWith<
          MonitoringEventLoadRemoteMonitoringOnly>
      get copyWith => _$MonitoringEventLoadRemoteMonitoringOnlyCopyWithImpl<
          MonitoringEventLoadRemoteMonitoringOnly>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MonitoringEventLoadRemoteMonitoringOnly &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter);

  @override
  String toString() {
    return 'MonitoringEvent.loadRemoteMonitoringOnly(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $MonitoringEventLoadRemoteMonitoringOnlyCopyWith<$Res>
    implements $MonitoringEventCopyWith<$Res> {
  factory $MonitoringEventLoadRemoteMonitoringOnlyCopyWith(
          MonitoringEventLoadRemoteMonitoringOnly value,
          $Res Function(MonitoringEventLoadRemoteMonitoringOnly) _then) =
      _$MonitoringEventLoadRemoteMonitoringOnlyCopyWithImpl;
  @override
  @useResult
  $Res call({MonitoringFilterModel filter});
}

/// @nodoc
class _$MonitoringEventLoadRemoteMonitoringOnlyCopyWithImpl<$Res>
    implements $MonitoringEventLoadRemoteMonitoringOnlyCopyWith<$Res> {
  _$MonitoringEventLoadRemoteMonitoringOnlyCopyWithImpl(this._self, this._then);

  final MonitoringEventLoadRemoteMonitoringOnly _self;
  final $Res Function(MonitoringEventLoadRemoteMonitoringOnly) _then;

  /// Create a copy of MonitoringEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? filter = null,
  }) {
    return _then(MonitoringEventLoadRemoteMonitoringOnly(
      null == filter
          ? _self.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as MonitoringFilterModel,
    ));
  }
}

// dart format on
