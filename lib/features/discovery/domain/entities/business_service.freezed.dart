// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessService {

 String get id; String get name; String? get description;@JsonKey(name: 'price_amount') double? get priceAmount;@JsonKey(name: 'price_currency') String get priceCurrency;@JsonKey(name: 'price_unit') String? get priceUnit;@JsonKey(name: 'is_active') bool get isActive;
/// Create a copy of BusinessService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessServiceCopyWith<BusinessService> get copyWith => _$BusinessServiceCopyWithImpl<BusinessService>(this as BusinessService, _$identity);

  /// Serializes this BusinessService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessService&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.priceAmount, priceAmount) || other.priceAmount == priceAmount)&&(identical(other.priceCurrency, priceCurrency) || other.priceCurrency == priceCurrency)&&(identical(other.priceUnit, priceUnit) || other.priceUnit == priceUnit)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,priceAmount,priceCurrency,priceUnit,isActive);

@override
String toString() {
  return 'BusinessService(id: $id, name: $name, description: $description, priceAmount: $priceAmount, priceCurrency: $priceCurrency, priceUnit: $priceUnit, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $BusinessServiceCopyWith<$Res>  {
  factory $BusinessServiceCopyWith(BusinessService value, $Res Function(BusinessService) _then) = _$BusinessServiceCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description,@JsonKey(name: 'price_amount') double? priceAmount,@JsonKey(name: 'price_currency') String priceCurrency,@JsonKey(name: 'price_unit') String? priceUnit,@JsonKey(name: 'is_active') bool isActive
});




}
/// @nodoc
class _$BusinessServiceCopyWithImpl<$Res>
    implements $BusinessServiceCopyWith<$Res> {
  _$BusinessServiceCopyWithImpl(this._self, this._then);

  final BusinessService _self;
  final $Res Function(BusinessService) _then;

/// Create a copy of BusinessService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? priceAmount = freezed,Object? priceCurrency = null,Object? priceUnit = freezed,Object? isActive = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priceAmount: freezed == priceAmount ? _self.priceAmount : priceAmount // ignore: cast_nullable_to_non_nullable
as double?,priceCurrency: null == priceCurrency ? _self.priceCurrency : priceCurrency // ignore: cast_nullable_to_non_nullable
as String,priceUnit: freezed == priceUnit ? _self.priceUnit : priceUnit // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessService].
extension BusinessServicePatterns on BusinessService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessService value)  $default,){
final _that = this;
switch (_that) {
case _BusinessService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessService value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description, @JsonKey(name: 'price_amount')  double? priceAmount, @JsonKey(name: 'price_currency')  String priceCurrency, @JsonKey(name: 'price_unit')  String? priceUnit, @JsonKey(name: 'is_active')  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessService() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.priceAmount,_that.priceCurrency,_that.priceUnit,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description, @JsonKey(name: 'price_amount')  double? priceAmount, @JsonKey(name: 'price_currency')  String priceCurrency, @JsonKey(name: 'price_unit')  String? priceUnit, @JsonKey(name: 'is_active')  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _BusinessService():
return $default(_that.id,_that.name,_that.description,_that.priceAmount,_that.priceCurrency,_that.priceUnit,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description, @JsonKey(name: 'price_amount')  double? priceAmount, @JsonKey(name: 'price_currency')  String priceCurrency, @JsonKey(name: 'price_unit')  String? priceUnit, @JsonKey(name: 'is_active')  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _BusinessService() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.priceAmount,_that.priceCurrency,_that.priceUnit,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessService implements BusinessService {
  const _BusinessService({required this.id, required this.name, this.description, @JsonKey(name: 'price_amount') this.priceAmount, @JsonKey(name: 'price_currency') this.priceCurrency = 'KES', @JsonKey(name: 'price_unit') this.priceUnit, @JsonKey(name: 'is_active') this.isActive = true});
  factory _BusinessService.fromJson(Map<String, dynamic> json) => _$BusinessServiceFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override@JsonKey(name: 'price_amount') final  double? priceAmount;
@override@JsonKey(name: 'price_currency') final  String priceCurrency;
@override@JsonKey(name: 'price_unit') final  String? priceUnit;
@override@JsonKey(name: 'is_active') final  bool isActive;

/// Create a copy of BusinessService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessServiceCopyWith<_BusinessService> get copyWith => __$BusinessServiceCopyWithImpl<_BusinessService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessServiceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessService&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.priceAmount, priceAmount) || other.priceAmount == priceAmount)&&(identical(other.priceCurrency, priceCurrency) || other.priceCurrency == priceCurrency)&&(identical(other.priceUnit, priceUnit) || other.priceUnit == priceUnit)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,priceAmount,priceCurrency,priceUnit,isActive);

@override
String toString() {
  return 'BusinessService(id: $id, name: $name, description: $description, priceAmount: $priceAmount, priceCurrency: $priceCurrency, priceUnit: $priceUnit, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$BusinessServiceCopyWith<$Res> implements $BusinessServiceCopyWith<$Res> {
  factory _$BusinessServiceCopyWith(_BusinessService value, $Res Function(_BusinessService) _then) = __$BusinessServiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description,@JsonKey(name: 'price_amount') double? priceAmount,@JsonKey(name: 'price_currency') String priceCurrency,@JsonKey(name: 'price_unit') String? priceUnit,@JsonKey(name: 'is_active') bool isActive
});




}
/// @nodoc
class __$BusinessServiceCopyWithImpl<$Res>
    implements _$BusinessServiceCopyWith<$Res> {
  __$BusinessServiceCopyWithImpl(this._self, this._then);

  final _BusinessService _self;
  final $Res Function(_BusinessService) _then;

/// Create a copy of BusinessService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? priceAmount = freezed,Object? priceCurrency = null,Object? priceUnit = freezed,Object? isActive = null,}) {
  return _then(_BusinessService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priceAmount: freezed == priceAmount ? _self.priceAmount : priceAmount // ignore: cast_nullable_to_non_nullable
as double?,priceCurrency: null == priceCurrency ? _self.priceCurrency : priceCurrency // ignore: cast_nullable_to_non_nullable
as String,priceUnit: freezed == priceUnit ? _self.priceUnit : priceUnit // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
