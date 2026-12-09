// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monitoring_filter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MonitoringFilterModel {
  String get date;
  MonitoringTypeEnum get type;
  bool get isKiloWall;
  bool get forceUpdate;

  /// Create a copy of MonitoringFilterModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MonitoringFilterModelCopyWith<MonitoringFilterModel> get copyWith =>
      _$MonitoringFilterModelCopyWithImpl<MonitoringFilterModel>(
          this as MonitoringFilterModel, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MonitoringFilterModel &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isKiloWall, isKiloWall) ||
                other.isKiloWall == isKiloWall) &&
            (identical(other.forceUpdate, forceUpdate) ||
                other.forceUpdate == forceUpdate));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, date, type, isKiloWall, forceUpdate);

  @override
  String toString() {
    return 'MonitoringFilterModel(date: $date, type: $type, isKiloWall: $isKiloWall, forceUpdate: $forceUpdate)';
  }
}

/// @nodoc
abstract mixin class $MonitoringFilterModelCopyWith<$Res> {
  factory $MonitoringFilterModelCopyWith(MonitoringFilterModel value,
          $Res Function(MonitoringFilterModel) _then) =
      _$MonitoringFilterModelCopyWithImpl;
  @useResult
  $Res call(
      {String date,
      MonitoringTypeEnum type,
      bool isKiloWall,
      bool forceUpdate});
}

/// @nodoc
class _$MonitoringFilterModelCopyWithImpl<$Res>
    implements $MonitoringFilterModelCopyWith<$Res> {
  _$MonitoringFilterModelCopyWithImpl(this._self, this._then);

  final MonitoringFilterModel _self;
  final $Res Function(MonitoringFilterModel) _then;

  /// Create a copy of MonitoringFilterModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? type = null,
    Object? isKiloWall = null,
    Object? forceUpdate = null,
  }) {
    return _then(_self.copyWith(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as MonitoringTypeEnum,
      isKiloWall: null == isKiloWall
          ? _self.isKiloWall
          : isKiloWall // ignore: cast_nullable_to_non_nullable
              as bool,
      forceUpdate: null == forceUpdate
          ? _self.forceUpdate
          : forceUpdate // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [MonitoringFilterModel].
extension MonitoringFilterModelPatterns on MonitoringFilterModel {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MonitoringFilterModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MonitoringFilterModel() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_MonitoringFilterModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MonitoringFilterModel():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MonitoringFilterModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MonitoringFilterModel() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String date, MonitoringTypeEnum type, bool isKiloWall,
            bool forceUpdate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MonitoringFilterModel() when $default != null:
        return $default(
            _that.date, _that.type, _that.isKiloWall, _that.forceUpdate);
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
  TResult when<TResult extends Object?>(
    TResult Function(String date, MonitoringTypeEnum type, bool isKiloWall,
            bool forceUpdate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MonitoringFilterModel():
        return $default(
            _that.date, _that.type, _that.isKiloWall, _that.forceUpdate);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String date, MonitoringTypeEnum type, bool isKiloWall,
            bool forceUpdate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MonitoringFilterModel() when $default != null:
        return $default(
            _that.date, _that.type, _that.isKiloWall, _that.forceUpdate);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _MonitoringFilterModel implements MonitoringFilterModel {
  const _MonitoringFilterModel(
      {required this.date,
      required this.type,
      required this.isKiloWall,
      required this.forceUpdate});

  @override
  final String date;
  @override
  final MonitoringTypeEnum type;
  @override
  final bool isKiloWall;
  @override
  final bool forceUpdate;

  /// Create a copy of MonitoringFilterModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MonitoringFilterModelCopyWith<_MonitoringFilterModel> get copyWith =>
      __$MonitoringFilterModelCopyWithImpl<_MonitoringFilterModel>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MonitoringFilterModel &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isKiloWall, isKiloWall) ||
                other.isKiloWall == isKiloWall) &&
            (identical(other.forceUpdate, forceUpdate) ||
                other.forceUpdate == forceUpdate));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, date, type, isKiloWall, forceUpdate);

  @override
  String toString() {
    return 'MonitoringFilterModel(date: $date, type: $type, isKiloWall: $isKiloWall, forceUpdate: $forceUpdate)';
  }
}

/// @nodoc
abstract mixin class _$MonitoringFilterModelCopyWith<$Res>
    implements $MonitoringFilterModelCopyWith<$Res> {
  factory _$MonitoringFilterModelCopyWith(_MonitoringFilterModel value,
          $Res Function(_MonitoringFilterModel) _then) =
      __$MonitoringFilterModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String date,
      MonitoringTypeEnum type,
      bool isKiloWall,
      bool forceUpdate});
}

/// @nodoc
class __$MonitoringFilterModelCopyWithImpl<$Res>
    implements _$MonitoringFilterModelCopyWith<$Res> {
  __$MonitoringFilterModelCopyWithImpl(this._self, this._then);

  final _MonitoringFilterModel _self;
  final $Res Function(_MonitoringFilterModel) _then;

  /// Create a copy of MonitoringFilterModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
    Object? type = null,
    Object? isKiloWall = null,
    Object? forceUpdate = null,
  }) {
    return _then(_MonitoringFilterModel(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as MonitoringTypeEnum,
      isKiloWall: null == isKiloWall
          ? _self.isKiloWall
          : isKiloWall // ignore: cast_nullable_to_non_nullable
              as bool,
      forceUpdate: null == forceUpdate
          ? _self.forceUpdate
          : forceUpdate // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
