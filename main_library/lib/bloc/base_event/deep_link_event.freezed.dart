// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_link_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeepLinkEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepLinkEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeepLinkEvent()';
}


}

/// @nodoc
class $DeepLinkEventCopyWith<$Res>  {
$DeepLinkEventCopyWith(DeepLinkEvent _, $Res Function(DeepLinkEvent) __);
}


/// Adds pattern-matching-related methods to [DeepLinkEvent].
extension DeepLinkEventPatterns on DeepLinkEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeepLinkEventObserveStrings value)?  observeStrings,TResult Function( DeepLinkEventObserveUri value)?  observeUri,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeepLinkEventObserveStrings() when observeStrings != null:
return observeStrings(_that);case DeepLinkEventObserveUri() when observeUri != null:
return observeUri(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeepLinkEventObserveStrings value)  observeStrings,required TResult Function( DeepLinkEventObserveUri value)  observeUri,}){
final _that = this;
switch (_that) {
case DeepLinkEventObserveStrings():
return observeStrings(_that);case DeepLinkEventObserveUri():
return observeUri(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeepLinkEventObserveStrings value)?  observeStrings,TResult? Function( DeepLinkEventObserveUri value)?  observeUri,}){
final _that = this;
switch (_that) {
case DeepLinkEventObserveStrings() when observeStrings != null:
return observeStrings(_that);case DeepLinkEventObserveUri() when observeUri != null:
return observeUri(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  observeStrings,TResult Function()?  observeUri,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeepLinkEventObserveStrings() when observeStrings != null:
return observeStrings();case DeepLinkEventObserveUri() when observeUri != null:
return observeUri();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  observeStrings,required TResult Function()  observeUri,}) {final _that = this;
switch (_that) {
case DeepLinkEventObserveStrings():
return observeStrings();case DeepLinkEventObserveUri():
return observeUri();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  observeStrings,TResult? Function()?  observeUri,}) {final _that = this;
switch (_that) {
case DeepLinkEventObserveStrings() when observeStrings != null:
return observeStrings();case DeepLinkEventObserveUri() when observeUri != null:
return observeUri();case _:
  return null;

}
}

}

/// @nodoc


class DeepLinkEventObserveStrings extends DeepLinkEvent {
   DeepLinkEventObserveStrings(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepLinkEventObserveStrings);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeepLinkEvent.observeStrings()';
}


}




/// @nodoc


class DeepLinkEventObserveUri extends DeepLinkEvent {
   DeepLinkEventObserveUri(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepLinkEventObserveUri);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeepLinkEvent.observeUri()';
}


}




// dart format on
