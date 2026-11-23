// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enquiry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Enquiry {

 String get id;@JsonKey(name: 'customer_id') String get customerId;@JsonKey(name: 'business_id') String get businessId;@JsonKey(name: 'service_id') String? get serviceId; String get message; String get status;@JsonKey(name: 'business_name') String get businessName;@JsonKey(name: 'service_name') String? get serviceName;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of Enquiry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnquiryCopyWith<Enquiry> get copyWith => _$EnquiryCopyWithImpl<Enquiry>(this as Enquiry, _$identity);

  /// Serializes this Enquiry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enquiry&&(identical(other.id, id) || other.id == id)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerId,businessId,serviceId,message,status,businessName,serviceName,createdAt,updatedAt);

@override
String toString() {
  return 'Enquiry(id: $id, customerId: $customerId, businessId: $businessId, serviceId: $serviceId, message: $message, status: $status, businessName: $businessName, serviceName: $serviceName, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $EnquiryCopyWith<$Res>  {
  factory $EnquiryCopyWith(Enquiry value, $Res Function(Enquiry) _then) = _$EnquiryCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'business_id') String businessId,@JsonKey(name: 'service_id') String? serviceId, String message, String status,@JsonKey(name: 'business_name') String businessName,@JsonKey(name: 'service_name') String? serviceName,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$EnquiryCopyWithImpl<$Res>
    implements $EnquiryCopyWith<$Res> {
  _$EnquiryCopyWithImpl(this._self, this._then);

  final Enquiry _self;
  final $Res Function(Enquiry) _then;

/// Create a copy of Enquiry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? customerId = null,Object? businessId = null,Object? serviceId = freezed,Object? message = null,Object? status = null,Object? businessName = null,Object? serviceName = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,businessId: null == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,serviceName: freezed == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Enquiry].
extension EnquiryPatterns on Enquiry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Enquiry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Enquiry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Enquiry value)  $default,){
final _that = this;
switch (_that) {
case _Enquiry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Enquiry value)?  $default,){
final _that = this;
switch (_that) {
case _Enquiry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'business_id')  String businessId, @JsonKey(name: 'service_id')  String? serviceId,  String message,  String status, @JsonKey(name: 'business_name')  String businessName, @JsonKey(name: 'service_name')  String? serviceName, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Enquiry() when $default != null:
return $default(_that.id,_that.customerId,_that.businessId,_that.serviceId,_that.message,_that.status,_that.businessName,_that.serviceName,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'business_id')  String businessId, @JsonKey(name: 'service_id')  String? serviceId,  String message,  String status, @JsonKey(name: 'business_name')  String businessName, @JsonKey(name: 'service_name')  String? serviceName, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Enquiry():
return $default(_that.id,_that.customerId,_that.businessId,_that.serviceId,_that.message,_that.status,_that.businessName,_that.serviceName,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'business_id')  String businessId, @JsonKey(name: 'service_id')  String? serviceId,  String message,  String status, @JsonKey(name: 'business_name')  String businessName, @JsonKey(name: 'service_name')  String? serviceName, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Enquiry() when $default != null:
return $default(_that.id,_that.customerId,_that.businessId,_that.serviceId,_that.message,_that.status,_that.businessName,_that.serviceName,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Enquiry implements Enquiry {
  const _Enquiry({required this.id, @JsonKey(name: 'customer_id') required this.customerId, @JsonKey(name: 'business_id') required this.businessId, @JsonKey(name: 'service_id') this.serviceId, required this.message, this.status = 'pending', @JsonKey(name: 'business_name') required this.businessName, @JsonKey(name: 'service_name') this.serviceName, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _Enquiry.fromJson(Map<String, dynamic> json) => _$EnquiryFromJson(json);

@override final  String id;
@override@JsonKey(name: 'customer_id') final  String customerId;
@override@JsonKey(name: 'business_id') final  String businessId;
@override@JsonKey(name: 'service_id') final  String? serviceId;
@override final  String message;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'business_name') final  String businessName;
@override@JsonKey(name: 'service_name') final  String? serviceName;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of Enquiry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnquiryCopyWith<_Enquiry> get copyWith => __$EnquiryCopyWithImpl<_Enquiry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnquiryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Enquiry&&(identical(other.id, id) || other.id == id)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.serviceName, serviceName) || other.serviceName == serviceName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerId,businessId,serviceId,message,status,businessName,serviceName,createdAt,updatedAt);

@override
String toString() {
  return 'Enquiry(id: $id, customerId: $customerId, businessId: $businessId, serviceId: $serviceId, message: $message, status: $status, businessName: $businessName, serviceName: $serviceName, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$EnquiryCopyWith<$Res> implements $EnquiryCopyWith<$Res> {
  factory _$EnquiryCopyWith(_Enquiry value, $Res Function(_Enquiry) _then) = __$EnquiryCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'business_id') String businessId,@JsonKey(name: 'service_id') String? serviceId, String message, String status,@JsonKey(name: 'business_name') String businessName,@JsonKey(name: 'service_name') String? serviceName,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$EnquiryCopyWithImpl<$Res>
    implements _$EnquiryCopyWith<$Res> {
  __$EnquiryCopyWithImpl(this._self, this._then);

  final _Enquiry _self;
  final $Res Function(_Enquiry) _then;

/// Create a copy of Enquiry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? customerId = null,Object? businessId = null,Object? serviceId = freezed,Object? message = null,Object? status = null,Object? businessName = null,Object? serviceName = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Enquiry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,businessId: null == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,serviceName: freezed == serviceName ? _self.serviceName : serviceName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
