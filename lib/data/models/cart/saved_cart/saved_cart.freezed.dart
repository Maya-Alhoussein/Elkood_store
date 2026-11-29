// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_cart.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedCart {

 int get id; int get userId; DateTime get date; List<CartItem> get items;/// `true` for carts fetched from `GET /carts/user/{id}`.
 bool get fromServer;
/// Create a copy of SavedCart
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedCartCopyWith<SavedCart> get copyWith => _$SavedCartCopyWithImpl<SavedCart>(this as SavedCart, _$identity);

  /// Serializes this SavedCart to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SavedCart;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedCart&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.fromServer, _this.fromServer) || other.fromServer == _this.fromServer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SavedCart;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.date,const DeepCollectionEquality().hash(_this.items),_this.fromServer);
}

@override
String toString() {
  final _this = this as SavedCart;
  return 'SavedCart(id: ${_this.id}, userId: ${_this.userId}, date: ${_this.date}, items: ${_this.items}, fromServer: ${_this.fromServer})';
}


}

/// @nodoc
abstract mixin class $SavedCartCopyWith<$Res>  {
  factory $SavedCartCopyWith(SavedCart value, $Res Function(SavedCart) _then) = _$SavedCartCopyWithImpl;
@useResult
$Res call({
 int id, int userId, DateTime date, List<CartItem> items, bool fromServer
});




}
/// @nodoc
class _$SavedCartCopyWithImpl<$Res>
    implements $SavedCartCopyWith<$Res> {
  _$SavedCartCopyWithImpl(this._self, this._then);

  final SavedCart _self;
  final $Res Function(SavedCart) _then;

/// Create a copy of SavedCart
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? date = null,Object? items = null,Object? fromServer = null,}) {
  return _then(SavedCart(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CartItem>,fromServer: null == fromServer ? _self.fromServer : fromServer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedCart].
extension SavedCartPatterns on SavedCart {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedCart value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedCart() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedCart value)  $default,){
final _that = this;
switch (_that) {
case _SavedCart():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedCart value)?  $default,){
final _that = this;
switch (_that) {
case _SavedCart() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int userId,  DateTime date,  List<CartItem> items,  bool fromServer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedCart() when $default != null:
return $default(_that.id,_that.userId,_that.date,_that.items,_that.fromServer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int userId,  DateTime date,  List<CartItem> items,  bool fromServer)  $default,) {final _that = this;
switch (_that) {
case _SavedCart():
return $default(_that.id,_that.userId,_that.date,_that.items,_that.fromServer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int userId,  DateTime date,  List<CartItem> items,  bool fromServer)?  $default,) {final _that = this;
switch (_that) {
case _SavedCart() when $default != null:
return $default(_that.id,_that.userId,_that.date,_that.items,_that.fromServer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SavedCart extends SavedCart {
  const _SavedCart({required this.id, required this.userId, required this.date, required  List<CartItem> items, this.fromServer = false}): _items = items,super._();
  factory _SavedCart.fromJson(Map<String, dynamic> json) => _$SavedCartFromJson(json);

@override final  int id;
@override final  int userId;
@override final  DateTime date;
 final  List<CartItem> _items;
@override List<CartItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// `true` for carts fetched from `GET /carts/user/{id}`.
@override@JsonKey() final  bool fromServer;

/// Create a copy of SavedCart
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedCartCopyWith<_SavedCart> get copyWith => __$SavedCartCopyWithImpl<_SavedCart>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavedCartToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedCart&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.fromServer, fromServer) || other.fromServer == fromServer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,date,const DeepCollectionEquality().hash(_items),fromServer);
}

@override
String toString() {
    return 'SavedCart(id: $id, userId: $userId, date: $date, items: $items, fromServer: $fromServer)';
}


}

/// @nodoc
abstract mixin class _$SavedCartCopyWith<$Res> implements $SavedCartCopyWith<$Res> {
  factory _$SavedCartCopyWith(_SavedCart value, $Res Function(_SavedCart) _then) = __$SavedCartCopyWithImpl;
@override @useResult
$Res call({
 int id, int userId, DateTime date, List<CartItem> items, bool fromServer
});




}
/// @nodoc
class __$SavedCartCopyWithImpl<$Res>
    implements _$SavedCartCopyWith<$Res> {
  __$SavedCartCopyWithImpl(this._self, this._then);

  final _SavedCart _self;
  final $Res Function(_SavedCart) _then;

/// Create a copy of SavedCart
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? date = null,Object? items = null,Object? fromServer = null,}) {
  return _then(_SavedCart(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CartItem>,fromServer: null == fromServer ? _self.fromServer : fromServer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
