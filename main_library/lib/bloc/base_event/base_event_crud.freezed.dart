// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'base_event_crud.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BaseEventCRUD<T,V> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUD<T, V>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>()';
}


}

/// @nodoc
class $BaseEventCRUDCopyWith<T,V,$Res>  {
$BaseEventCRUDCopyWith(BaseEventCRUD<T, V> _, $Res Function(BaseEventCRUD<T, V>) __);
}


/// Adds pattern-matching-related methods to [BaseEventCRUD].
extension BaseEventCRUDPatterns<T,V> on BaseEventCRUD<T, V> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BaseEventCRUDInitiate<T, V> value)?  initiate,TResult Function( BaseEventCRUDLoadList<T, V> value)?  loadingList,TResult Function( BaseEventCRUDLoadCount<T, V> value)?  loadingCount,TResult Function( BaseEventCRUDLoadCachedList<T, V> value)?  loadingCachedList,TResult Function( BaseEventCRUDLoadDetails<T, V> value)?  loadDetails,TResult Function( BaseEventCRUDAllForMap<T, V> value)?  allForMap,TResult Function( BaseEventCRUDLoadPagingList<T, V> value)?  loadPagingList,TResult Function( BaseEventCRUDManage<T, V> value)?  manage,TResult Function( BaseEventCRUDManageForString<T, V> value)?  manageForString,TResult Function( BaseEventCRUDDelete<T, V> value)?  delete,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BaseEventCRUDInitiate() when initiate != null:
return initiate(_that);case BaseEventCRUDLoadList() when loadingList != null:
return loadingList(_that);case BaseEventCRUDLoadCount() when loadingCount != null:
return loadingCount(_that);case BaseEventCRUDLoadCachedList() when loadingCachedList != null:
return loadingCachedList(_that);case BaseEventCRUDLoadDetails() when loadDetails != null:
return loadDetails(_that);case BaseEventCRUDAllForMap() when allForMap != null:
return allForMap(_that);case BaseEventCRUDLoadPagingList() when loadPagingList != null:
return loadPagingList(_that);case BaseEventCRUDManage() when manage != null:
return manage(_that);case BaseEventCRUDManageForString() when manageForString != null:
return manageForString(_that);case BaseEventCRUDDelete() when delete != null:
return delete(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BaseEventCRUDInitiate<T, V> value)  initiate,required TResult Function( BaseEventCRUDLoadList<T, V> value)  loadingList,required TResult Function( BaseEventCRUDLoadCount<T, V> value)  loadingCount,required TResult Function( BaseEventCRUDLoadCachedList<T, V> value)  loadingCachedList,required TResult Function( BaseEventCRUDLoadDetails<T, V> value)  loadDetails,required TResult Function( BaseEventCRUDAllForMap<T, V> value)  allForMap,required TResult Function( BaseEventCRUDLoadPagingList<T, V> value)  loadPagingList,required TResult Function( BaseEventCRUDManage<T, V> value)  manage,required TResult Function( BaseEventCRUDManageForString<T, V> value)  manageForString,required TResult Function( BaseEventCRUDDelete<T, V> value)  delete,}){
final _that = this;
switch (_that) {
case BaseEventCRUDInitiate():
return initiate(_that);case BaseEventCRUDLoadList():
return loadingList(_that);case BaseEventCRUDLoadCount():
return loadingCount(_that);case BaseEventCRUDLoadCachedList():
return loadingCachedList(_that);case BaseEventCRUDLoadDetails():
return loadDetails(_that);case BaseEventCRUDAllForMap():
return allForMap(_that);case BaseEventCRUDLoadPagingList():
return loadPagingList(_that);case BaseEventCRUDManage():
return manage(_that);case BaseEventCRUDManageForString():
return manageForString(_that);case BaseEventCRUDDelete():
return delete(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BaseEventCRUDInitiate<T, V> value)?  initiate,TResult? Function( BaseEventCRUDLoadList<T, V> value)?  loadingList,TResult? Function( BaseEventCRUDLoadCount<T, V> value)?  loadingCount,TResult? Function( BaseEventCRUDLoadCachedList<T, V> value)?  loadingCachedList,TResult? Function( BaseEventCRUDLoadDetails<T, V> value)?  loadDetails,TResult? Function( BaseEventCRUDAllForMap<T, V> value)?  allForMap,TResult? Function( BaseEventCRUDLoadPagingList<T, V> value)?  loadPagingList,TResult? Function( BaseEventCRUDManage<T, V> value)?  manage,TResult? Function( BaseEventCRUDManageForString<T, V> value)?  manageForString,TResult? Function( BaseEventCRUDDelete<T, V> value)?  delete,}){
final _that = this;
switch (_that) {
case BaseEventCRUDInitiate() when initiate != null:
return initiate(_that);case BaseEventCRUDLoadList() when loadingList != null:
return loadingList(_that);case BaseEventCRUDLoadCount() when loadingCount != null:
return loadingCount(_that);case BaseEventCRUDLoadCachedList() when loadingCachedList != null:
return loadingCachedList(_that);case BaseEventCRUDLoadDetails() when loadDetails != null:
return loadDetails(_that);case BaseEventCRUDAllForMap() when allForMap != null:
return allForMap(_that);case BaseEventCRUDLoadPagingList() when loadPagingList != null:
return loadPagingList(_that);case BaseEventCRUDManage() when manage != null:
return manage(_that);case BaseEventCRUDManageForString() when manageForString != null:
return manageForString(_that);case BaseEventCRUDDelete() when delete != null:
return delete(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( dynamic payload)?  initiate,TResult Function( dynamic payload)?  loadingList,TResult Function( dynamic payload)?  loadingCount,TResult Function( dynamic payload)?  loadingCachedList,TResult Function( String id)?  loadDetails,TResult Function( V filter)?  allForMap,TResult Function( V filter)?  loadPagingList,TResult Function( T model)?  manage,TResult Function( T model)?  manageForString,TResult Function( T model)?  delete,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BaseEventCRUDInitiate() when initiate != null:
return initiate(_that.payload);case BaseEventCRUDLoadList() when loadingList != null:
return loadingList(_that.payload);case BaseEventCRUDLoadCount() when loadingCount != null:
return loadingCount(_that.payload);case BaseEventCRUDLoadCachedList() when loadingCachedList != null:
return loadingCachedList(_that.payload);case BaseEventCRUDLoadDetails() when loadDetails != null:
return loadDetails(_that.id);case BaseEventCRUDAllForMap() when allForMap != null:
return allForMap(_that.filter);case BaseEventCRUDLoadPagingList() when loadPagingList != null:
return loadPagingList(_that.filter);case BaseEventCRUDManage() when manage != null:
return manage(_that.model);case BaseEventCRUDManageForString() when manageForString != null:
return manageForString(_that.model);case BaseEventCRUDDelete() when delete != null:
return delete(_that.model);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( dynamic payload)  initiate,required TResult Function( dynamic payload)  loadingList,required TResult Function( dynamic payload)  loadingCount,required TResult Function( dynamic payload)  loadingCachedList,required TResult Function( String id)  loadDetails,required TResult Function( V filter)  allForMap,required TResult Function( V filter)  loadPagingList,required TResult Function( T model)  manage,required TResult Function( T model)  manageForString,required TResult Function( T model)  delete,}) {final _that = this;
switch (_that) {
case BaseEventCRUDInitiate():
return initiate(_that.payload);case BaseEventCRUDLoadList():
return loadingList(_that.payload);case BaseEventCRUDLoadCount():
return loadingCount(_that.payload);case BaseEventCRUDLoadCachedList():
return loadingCachedList(_that.payload);case BaseEventCRUDLoadDetails():
return loadDetails(_that.id);case BaseEventCRUDAllForMap():
return allForMap(_that.filter);case BaseEventCRUDLoadPagingList():
return loadPagingList(_that.filter);case BaseEventCRUDManage():
return manage(_that.model);case BaseEventCRUDManageForString():
return manageForString(_that.model);case BaseEventCRUDDelete():
return delete(_that.model);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( dynamic payload)?  initiate,TResult? Function( dynamic payload)?  loadingList,TResult? Function( dynamic payload)?  loadingCount,TResult? Function( dynamic payload)?  loadingCachedList,TResult? Function( String id)?  loadDetails,TResult? Function( V filter)?  allForMap,TResult? Function( V filter)?  loadPagingList,TResult? Function( T model)?  manage,TResult? Function( T model)?  manageForString,TResult? Function( T model)?  delete,}) {final _that = this;
switch (_that) {
case BaseEventCRUDInitiate() when initiate != null:
return initiate(_that.payload);case BaseEventCRUDLoadList() when loadingList != null:
return loadingList(_that.payload);case BaseEventCRUDLoadCount() when loadingCount != null:
return loadingCount(_that.payload);case BaseEventCRUDLoadCachedList() when loadingCachedList != null:
return loadingCachedList(_that.payload);case BaseEventCRUDLoadDetails() when loadDetails != null:
return loadDetails(_that.id);case BaseEventCRUDAllForMap() when allForMap != null:
return allForMap(_that.filter);case BaseEventCRUDLoadPagingList() when loadPagingList != null:
return loadPagingList(_that.filter);case BaseEventCRUDManage() when manage != null:
return manage(_that.model);case BaseEventCRUDManageForString() when manageForString != null:
return manageForString(_that.model);case BaseEventCRUDDelete() when delete != null:
return delete(_that.model);case _:
  return null;

}
}

}

/// @nodoc


class BaseEventCRUDInitiate<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDInitiate([this.payload = null]): super._();
  

@JsonKey() final  dynamic payload;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDInitiateCopyWith<T, V, BaseEventCRUDInitiate<T, V>> get copyWith => _$BaseEventCRUDInitiateCopyWithImpl<T, V, BaseEventCRUDInitiate<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDInitiate<T, V>&&const DeepCollectionEquality().equals(other.payload, payload));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(payload));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.initiate(payload: $payload)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDInitiateCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDInitiateCopyWith(BaseEventCRUDInitiate<T, V> value, $Res Function(BaseEventCRUDInitiate<T, V>) _then) = _$BaseEventCRUDInitiateCopyWithImpl;
@useResult
$Res call({
 dynamic payload
});




}
/// @nodoc
class _$BaseEventCRUDInitiateCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDInitiateCopyWith<T, V, $Res> {
  _$BaseEventCRUDInitiateCopyWithImpl(this._self, this._then);

  final BaseEventCRUDInitiate<T, V> _self;
  final $Res Function(BaseEventCRUDInitiate<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? payload = freezed,}) {
  return _then(BaseEventCRUDInitiate<T, V>(
freezed == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class BaseEventCRUDLoadList<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDLoadList([this.payload = null]): super._();
  

@JsonKey() final  dynamic payload;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDLoadListCopyWith<T, V, BaseEventCRUDLoadList<T, V>> get copyWith => _$BaseEventCRUDLoadListCopyWithImpl<T, V, BaseEventCRUDLoadList<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDLoadList<T, V>&&const DeepCollectionEquality().equals(other.payload, payload));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(payload));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.loadingList(payload: $payload)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDLoadListCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDLoadListCopyWith(BaseEventCRUDLoadList<T, V> value, $Res Function(BaseEventCRUDLoadList<T, V>) _then) = _$BaseEventCRUDLoadListCopyWithImpl;
@useResult
$Res call({
 dynamic payload
});




}
/// @nodoc
class _$BaseEventCRUDLoadListCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDLoadListCopyWith<T, V, $Res> {
  _$BaseEventCRUDLoadListCopyWithImpl(this._self, this._then);

  final BaseEventCRUDLoadList<T, V> _self;
  final $Res Function(BaseEventCRUDLoadList<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? payload = freezed,}) {
  return _then(BaseEventCRUDLoadList<T, V>(
freezed == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class BaseEventCRUDLoadCount<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDLoadCount([this.payload = null]): super._();
  

@JsonKey() final  dynamic payload;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDLoadCountCopyWith<T, V, BaseEventCRUDLoadCount<T, V>> get copyWith => _$BaseEventCRUDLoadCountCopyWithImpl<T, V, BaseEventCRUDLoadCount<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDLoadCount<T, V>&&const DeepCollectionEquality().equals(other.payload, payload));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(payload));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.loadingCount(payload: $payload)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDLoadCountCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDLoadCountCopyWith(BaseEventCRUDLoadCount<T, V> value, $Res Function(BaseEventCRUDLoadCount<T, V>) _then) = _$BaseEventCRUDLoadCountCopyWithImpl;
@useResult
$Res call({
 dynamic payload
});




}
/// @nodoc
class _$BaseEventCRUDLoadCountCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDLoadCountCopyWith<T, V, $Res> {
  _$BaseEventCRUDLoadCountCopyWithImpl(this._self, this._then);

  final BaseEventCRUDLoadCount<T, V> _self;
  final $Res Function(BaseEventCRUDLoadCount<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? payload = freezed,}) {
  return _then(BaseEventCRUDLoadCount<T, V>(
freezed == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class BaseEventCRUDLoadCachedList<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDLoadCachedList([this.payload = null]): super._();
  

@JsonKey() final  dynamic payload;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDLoadCachedListCopyWith<T, V, BaseEventCRUDLoadCachedList<T, V>> get copyWith => _$BaseEventCRUDLoadCachedListCopyWithImpl<T, V, BaseEventCRUDLoadCachedList<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDLoadCachedList<T, V>&&const DeepCollectionEquality().equals(other.payload, payload));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(payload));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.loadingCachedList(payload: $payload)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDLoadCachedListCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDLoadCachedListCopyWith(BaseEventCRUDLoadCachedList<T, V> value, $Res Function(BaseEventCRUDLoadCachedList<T, V>) _then) = _$BaseEventCRUDLoadCachedListCopyWithImpl;
@useResult
$Res call({
 dynamic payload
});




}
/// @nodoc
class _$BaseEventCRUDLoadCachedListCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDLoadCachedListCopyWith<T, V, $Res> {
  _$BaseEventCRUDLoadCachedListCopyWithImpl(this._self, this._then);

  final BaseEventCRUDLoadCachedList<T, V> _self;
  final $Res Function(BaseEventCRUDLoadCachedList<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? payload = freezed,}) {
  return _then(BaseEventCRUDLoadCachedList<T, V>(
freezed == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class BaseEventCRUDLoadDetails<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDLoadDetails(this.id): super._();
  

 final  String id;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDLoadDetailsCopyWith<T, V, BaseEventCRUDLoadDetails<T, V>> get copyWith => _$BaseEventCRUDLoadDetailsCopyWithImpl<T, V, BaseEventCRUDLoadDetails<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDLoadDetails<T, V>&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.loadDetails(id: $id)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDLoadDetailsCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDLoadDetailsCopyWith(BaseEventCRUDLoadDetails<T, V> value, $Res Function(BaseEventCRUDLoadDetails<T, V>) _then) = _$BaseEventCRUDLoadDetailsCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$BaseEventCRUDLoadDetailsCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDLoadDetailsCopyWith<T, V, $Res> {
  _$BaseEventCRUDLoadDetailsCopyWithImpl(this._self, this._then);

  final BaseEventCRUDLoadDetails<T, V> _self;
  final $Res Function(BaseEventCRUDLoadDetails<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(BaseEventCRUDLoadDetails<T, V>(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BaseEventCRUDAllForMap<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDAllForMap(this.filter): super._();
  

 final  V filter;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDAllForMapCopyWith<T, V, BaseEventCRUDAllForMap<T, V>> get copyWith => _$BaseEventCRUDAllForMapCopyWithImpl<T, V, BaseEventCRUDAllForMap<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDAllForMap<T, V>&&const DeepCollectionEquality().equals(other.filter, filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(filter));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.allForMap(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDAllForMapCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDAllForMapCopyWith(BaseEventCRUDAllForMap<T, V> value, $Res Function(BaseEventCRUDAllForMap<T, V>) _then) = _$BaseEventCRUDAllForMapCopyWithImpl;
@useResult
$Res call({
 V filter
});




}
/// @nodoc
class _$BaseEventCRUDAllForMapCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDAllForMapCopyWith<T, V, $Res> {
  _$BaseEventCRUDAllForMapCopyWithImpl(this._self, this._then);

  final BaseEventCRUDAllForMap<T, V> _self;
  final $Res Function(BaseEventCRUDAllForMap<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = freezed,}) {
  return _then(BaseEventCRUDAllForMap<T, V>(
freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as V,
  ));
}


}

/// @nodoc


class BaseEventCRUDLoadPagingList<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDLoadPagingList(this.filter): super._();
  

 final  V filter;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDLoadPagingListCopyWith<T, V, BaseEventCRUDLoadPagingList<T, V>> get copyWith => _$BaseEventCRUDLoadPagingListCopyWithImpl<T, V, BaseEventCRUDLoadPagingList<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDLoadPagingList<T, V>&&const DeepCollectionEquality().equals(other.filter, filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(filter));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.loadPagingList(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDLoadPagingListCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDLoadPagingListCopyWith(BaseEventCRUDLoadPagingList<T, V> value, $Res Function(BaseEventCRUDLoadPagingList<T, V>) _then) = _$BaseEventCRUDLoadPagingListCopyWithImpl;
@useResult
$Res call({
 V filter
});




}
/// @nodoc
class _$BaseEventCRUDLoadPagingListCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDLoadPagingListCopyWith<T, V, $Res> {
  _$BaseEventCRUDLoadPagingListCopyWithImpl(this._self, this._then);

  final BaseEventCRUDLoadPagingList<T, V> _self;
  final $Res Function(BaseEventCRUDLoadPagingList<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = freezed,}) {
  return _then(BaseEventCRUDLoadPagingList<T, V>(
freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as V,
  ));
}


}

/// @nodoc


class BaseEventCRUDManage<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDManage(this.model): super._();
  

 final  T model;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDManageCopyWith<T, V, BaseEventCRUDManage<T, V>> get copyWith => _$BaseEventCRUDManageCopyWithImpl<T, V, BaseEventCRUDManage<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDManage<T, V>&&const DeepCollectionEquality().equals(other.model, model));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(model));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.manage(model: $model)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDManageCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDManageCopyWith(BaseEventCRUDManage<T, V> value, $Res Function(BaseEventCRUDManage<T, V>) _then) = _$BaseEventCRUDManageCopyWithImpl;
@useResult
$Res call({
 T model
});




}
/// @nodoc
class _$BaseEventCRUDManageCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDManageCopyWith<T, V, $Res> {
  _$BaseEventCRUDManageCopyWithImpl(this._self, this._then);

  final BaseEventCRUDManage<T, V> _self;
  final $Res Function(BaseEventCRUDManage<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? model = freezed,}) {
  return _then(BaseEventCRUDManage<T, V>(
freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class BaseEventCRUDManageForString<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDManageForString(this.model): super._();
  

 final  T model;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDManageForStringCopyWith<T, V, BaseEventCRUDManageForString<T, V>> get copyWith => _$BaseEventCRUDManageForStringCopyWithImpl<T, V, BaseEventCRUDManageForString<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDManageForString<T, V>&&const DeepCollectionEquality().equals(other.model, model));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(model));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.manageForString(model: $model)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDManageForStringCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDManageForStringCopyWith(BaseEventCRUDManageForString<T, V> value, $Res Function(BaseEventCRUDManageForString<T, V>) _then) = _$BaseEventCRUDManageForStringCopyWithImpl;
@useResult
$Res call({
 T model
});




}
/// @nodoc
class _$BaseEventCRUDManageForStringCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDManageForStringCopyWith<T, V, $Res> {
  _$BaseEventCRUDManageForStringCopyWithImpl(this._self, this._then);

  final BaseEventCRUDManageForString<T, V> _self;
  final $Res Function(BaseEventCRUDManageForString<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? model = freezed,}) {
  return _then(BaseEventCRUDManageForString<T, V>(
freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class BaseEventCRUDDelete<T,V> extends BaseEventCRUD<T, V> {
   BaseEventCRUDDelete(this.model): super._();
  

 final  T model;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseEventCRUDDeleteCopyWith<T, V, BaseEventCRUDDelete<T, V>> get copyWith => _$BaseEventCRUDDeleteCopyWithImpl<T, V, BaseEventCRUDDelete<T, V>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseEventCRUDDelete<T, V>&&const DeepCollectionEquality().equals(other.model, model));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(model));
}

@override
String toString() {
    return 'BaseEventCRUD<$T, $V>.delete(model: $model)';
}


}

/// @nodoc
abstract mixin class $BaseEventCRUDDeleteCopyWith<T,V,$Res> implements $BaseEventCRUDCopyWith<T, V, $Res> {
  factory $BaseEventCRUDDeleteCopyWith(BaseEventCRUDDelete<T, V> value, $Res Function(BaseEventCRUDDelete<T, V>) _then) = _$BaseEventCRUDDeleteCopyWithImpl;
@useResult
$Res call({
 T model
});




}
/// @nodoc
class _$BaseEventCRUDDeleteCopyWithImpl<T,V,$Res>
    implements $BaseEventCRUDDeleteCopyWith<T, V, $Res> {
  _$BaseEventCRUDDeleteCopyWithImpl(this._self, this._then);

  final BaseEventCRUDDelete<T, V> _self;
  final $Res Function(BaseEventCRUDDelete<T, V>) _then;

/// Create a copy of BaseEventCRUD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? model = freezed,}) {
  return _then(BaseEventCRUDDelete<T, V>(
freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

// dart format on
