// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_in_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignInEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SignInEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SignInEvent()';
  }
}

/// @nodoc
class $SignInEventCopyWith<$Res> {
  $SignInEventCopyWith(SignInEvent _, $Res Function(SignInEvent) __);
}

/// Adds pattern-matching-related methods to [SignInEvent].
extension SignInEventPatterns on SignInEvent {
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
    TResult Function(SignInEventAuth value)? auth,
    TResult Function(SignInEventRefresh value)? refresh,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SignInEventAuth() when auth != null:
        return auth(_that);
      case SignInEventRefresh() when refresh != null:
        return refresh(_that);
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
    required TResult Function(SignInEventAuth value) auth,
    required TResult Function(SignInEventRefresh value) refresh,
  }) {
    final _that = this;
    switch (_that) {
      case SignInEventAuth():
        return auth(_that);
      case SignInEventRefresh():
        return refresh(_that);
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
    TResult? Function(SignInEventAuth value)? auth,
    TResult? Function(SignInEventRefresh value)? refresh,
  }) {
    final _that = this;
    switch (_that) {
      case SignInEventAuth() when auth != null:
        return auth(_that);
      case SignInEventRefresh() when refresh != null:
        return refresh(_that);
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
    TResult Function(String email)? auth,
    TResult Function(String refresh_token)? refresh,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SignInEventAuth() when auth != null:
        return auth(_that.email);
      case SignInEventRefresh() when refresh != null:
        return refresh(_that.refresh_token);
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
    required TResult Function(String email) auth,
    required TResult Function(String refresh_token) refresh,
  }) {
    final _that = this;
    switch (_that) {
      case SignInEventAuth():
        return auth(_that.email);
      case SignInEventRefresh():
        return refresh(_that.refresh_token);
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
    TResult? Function(String email)? auth,
    TResult? Function(String refresh_token)? refresh,
  }) {
    final _that = this;
    switch (_that) {
      case SignInEventAuth() when auth != null:
        return auth(_that.email);
      case SignInEventRefresh() when refresh != null:
        return refresh(_that.refresh_token);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SignInEventAuth extends SignInEvent {
  SignInEventAuth(this.email) : super._();

  final String email;

  /// Create a copy of SignInEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignInEventAuthCopyWith<SignInEventAuth> get copyWith =>
      _$SignInEventAuthCopyWithImpl<SignInEventAuth>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignInEventAuth &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'SignInEvent.auth(email: $email)';
  }
}

/// @nodoc
abstract mixin class $SignInEventAuthCopyWith<$Res>
    implements $SignInEventCopyWith<$Res> {
  factory $SignInEventAuthCopyWith(
          SignInEventAuth value, $Res Function(SignInEventAuth) _then) =
      _$SignInEventAuthCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$SignInEventAuthCopyWithImpl<$Res>
    implements $SignInEventAuthCopyWith<$Res> {
  _$SignInEventAuthCopyWithImpl(this._self, this._then);

  final SignInEventAuth _self;
  final $Res Function(SignInEventAuth) _then;

  /// Create a copy of SignInEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(SignInEventAuth(
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SignInEventRefresh extends SignInEvent {
  SignInEventRefresh(this.refresh_token) : super._();

  final String refresh_token;

  /// Create a copy of SignInEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignInEventRefreshCopyWith<SignInEventRefresh> get copyWith =>
      _$SignInEventRefreshCopyWithImpl<SignInEventRefresh>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignInEventRefresh &&
            (identical(other.refresh_token, refresh_token) ||
                other.refresh_token == refresh_token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, refresh_token);

  @override
  String toString() {
    return 'SignInEvent.refresh(refresh_token: $refresh_token)';
  }
}

/// @nodoc
abstract mixin class $SignInEventRefreshCopyWith<$Res>
    implements $SignInEventCopyWith<$Res> {
  factory $SignInEventRefreshCopyWith(
          SignInEventRefresh value, $Res Function(SignInEventRefresh) _then) =
      _$SignInEventRefreshCopyWithImpl;
  @useResult
  $Res call({String refresh_token});
}

/// @nodoc
class _$SignInEventRefreshCopyWithImpl<$Res>
    implements $SignInEventRefreshCopyWith<$Res> {
  _$SignInEventRefreshCopyWithImpl(this._self, this._then);

  final SignInEventRefresh _self;
  final $Res Function(SignInEventRefresh) _then;

  /// Create a copy of SignInEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? refresh_token = null,
  }) {
    return _then(SignInEventRefresh(
      null == refresh_token
          ? _self.refresh_token
          : refresh_token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
