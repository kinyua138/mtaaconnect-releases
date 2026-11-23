// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'provider_business.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProviderBusiness {

 String get id; String get name;@JsonKey(name: 'category_id') String get categoryId;@JsonKey(name: 'category_name') String get categoryName; String? get description; String? get county; String? get neighbourhood; String? get address; String? get phone;@JsonKey(name: 'whatsapp_number') String? get whatsappNumber;@JsonKey(name: 'profile_photo_url') String? get profilePhotoUrl;@JsonKey(name: 'is_published') bool get isPublished;@JsonKey(name: 'verification_status') String get verificationStatus;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of ProviderBusiness
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProviderBusinessCopyWith<ProviderBusiness> get copyWith => _$ProviderBusinessCopyWithImpl<ProviderBusiness>(this as ProviderBusiness, _$identity);

  /// Serializes this ProviderBusiness to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProviderBusiness&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.description, description) || other.description == description)&&(identical(other.county, county) || other.county == county)&&(identical(other.neighbourhood, neighbourhood) || other.neighbourhood == neighbourhood)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.whatsappNumber, whatsappNumber) || other.whatsappNumber == whatsappNumber)&&(identical(other.profilePhotoUrl, profilePhotoUrl) || other.profilePhotoUrl == profilePhotoUrl)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.verificationStatus, verificationStatus) || other.verificationStatus == verificationStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,categoryId,categoryName,description,county,neighbourhood,address,phone,whatsappNumber,profilePhotoUrl,isPublished,verificationStatus,createdAt);

@override
String toString() {
  return 'ProviderBusiness(id: $id, name: $name, categoryId: $categoryId, categoryName: $categoryName, description: $description, county: $county, neighbourhood: $neighbourhood, address: $address, phone: $phone, whatsappNumber: $whatsappNumber, profilePhotoUrl: $profilePhotoUrl, isPublished: $isPublished, verificationStatus: $verificationStatus, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ProviderBusinessCopyWith<$Res>  {
  factory $ProviderBusinessCopyWith(ProviderBusiness value, $Res Function(ProviderBusiness) _then) = _$ProviderBusinessCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'category_id') String categoryId,@JsonKey(name: 'category_name') String categoryName, String? description, String? county, String? neighbourhood, String? address, String? phone,@JsonKey(name: 'whatsapp_number') String? whatsappNumber,@JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,@JsonKey(name: 'is_published') bool isPublished,@JsonKey(name: 'verification_status') String verificationStatus,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$ProviderBusinessCopyWithImpl<$Res>
    implements $ProviderBusinessCopyWith<$Res> {
  _$ProviderBusinessCopyWithImpl(this._self, this._then);

  final ProviderBusiness _self;
  final $Res Function(ProviderBusiness) _then;

/// Create a copy of ProviderBusiness
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? categoryId = null,Object? categoryName = null,Object? description = freezed,Object? county = freezed,Object? neighbourhood = freezed,Object? address = freezed,Object? phone = freezed,Object? whatsappNumber = freezed,Object? profilePhotoUrl = freezed,Object? isPublished = null,Object? verificationStatus = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,county: freezed == county ? _self.county : county // ignore: cast_nullable_to_non_nullable
as String?,neighbourhood: freezed == neighbourhood ? _self.neighbourhood : neighbourhood // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,whatsappNumber: freezed == whatsappNumber ? _self.whatsappNumber : whatsappNumber // ignore: cast_nullable_to_non_nullable
as String?,profilePhotoUrl: freezed == profilePhotoUrl ? _self.profilePhotoUrl : profilePhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,verificationStatus: null == verificationStatus ? _self.verificationStatus : verificationStatus // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ProviderBusiness].
extension ProviderBusinessPatterns on ProviderBusiness {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProviderBusiness value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProviderBusiness() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProviderBusiness value)  $default,){
final _that = this;
switch (_that) {
case _ProviderBusiness():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProviderBusiness value)?  $default,){
final _that = this;
switch (_that) {
case _ProviderBusiness() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName,  String? description,  String? county,  String? neighbourhood,  String? address,  String? phone, @JsonKey(name: 'whatsapp_number')  String? whatsappNumber, @JsonKey(name: 'profile_photo_url')  String? profilePhotoUrl, @JsonKey(name: 'is_published')  bool isPublished, @JsonKey(name: 'verification_status')  String verificationStatus, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProviderBusiness() when $default != null:
return $default(_that.id,_that.name,_that.categoryId,_that.categoryName,_that.description,_that.county,_that.neighbourhood,_that.address,_that.phone,_that.whatsappNumber,_that.profilePhotoUrl,_that.isPublished,_that.verificationStatus,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName,  String? description,  String? county,  String? neighbourhood,  String? address,  String? phone, @JsonKey(name: 'whatsapp_number')  String? whatsappNumber, @JsonKey(name: 'profile_photo_url')  String? profilePhotoUrl, @JsonKey(name: 'is_published')  bool isPublished, @JsonKey(name: 'verification_status')  String verificationStatus, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ProviderBusiness():
return $default(_that.id,_that.name,_that.categoryId,_that.categoryName,_that.description,_that.county,_that.neighbourhood,_that.address,_that.phone,_that.whatsappNumber,_that.profilePhotoUrl,_that.isPublished,_that.verificationStatus,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'category_id')  String categoryId, @JsonKey(name: 'category_name')  String categoryName,  String? description,  String? county,  String? neighbourhood,  String? address,  String? phone, @JsonKey(name: 'whatsapp_number')  String? whatsappNumber, @JsonKey(name: 'profile_photo_url')  String? profilePhotoUrl, @JsonKey(name: 'is_published')  bool isPublished, @JsonKey(name: 'verification_status')  String verificationStatus, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ProviderBusiness() when $default != null:
return $default(_that.id,_that.name,_that.categoryId,_that.categoryName,_that.description,_that.county,_that.neighbourhood,_that.address,_that.phone,_that.whatsappNumber,_that.profilePhotoUrl,_that.isPublished,_that.verificationStatus,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProviderBusiness implements ProviderBusiness {
  const _ProviderBusiness({required this.id, required this.name, @JsonKey(name: 'category_id') required this.categoryId, @JsonKey(name: 'category_name') required this.categoryName, this.description, this.county, this.neighbourhood, this.address, this.phone, @JsonKey(name: 'whatsapp_number') this.whatsappNumber, @JsonKey(name: 'profile_photo_url') this.profilePhotoUrl, @JsonKey(name: 'is_published') this.isPublished = false, @JsonKey(name: 'verification_status') this.verificationStatus = 'pending', @JsonKey(name: 'created_at') required this.createdAt});
  factory _ProviderBusiness.fromJson(Map<String, dynamic> json) => _$ProviderBusinessFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'category_id') final  String categoryId;
@override@JsonKey(name: 'category_name') final  String categoryName;
@override final  String? description;
@override final  String? county;
@override final  String? neighbourhood;
@override final  String? address;
@override final  String? phone;
@override@JsonKey(name: 'whatsapp_number') final  String? whatsappNumber;
@override@JsonKey(name: 'profile_photo_url') final  String? profilePhotoUrl;
@override@JsonKey(name: 'is_published') final  bool isPublished;
@override@JsonKey(name: 'verification_status') final  String verificationStatus;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of ProviderBusiness
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProviderBusinessCopyWith<_ProviderBusiness> get copyWith => __$ProviderBusinessCopyWithImpl<_ProviderBusiness>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProviderBusinessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProviderBusiness&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.description, description) || other.description == description)&&(identical(other.county, county) || other.county == county)&&(identical(other.neighbourhood, neighbourhood) || other.neighbourhood == neighbourhood)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.whatsappNumber, whatsappNumber) || other.whatsappNumber == whatsappNumber)&&(identical(other.profilePhotoUrl, profilePhotoUrl) || other.profilePhotoUrl == profilePhotoUrl)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.verificationStatus, verificationStatus) || other.verificationStatus == verificationStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,categoryId,categoryName,description,county,neighbourhood,address,phone,whatsappNumber,profilePhotoUrl,isPublished,verificationStatus,createdAt);

@override
String toString() {
  return 'ProviderBusiness(id: $id, name: $name, categoryId: $categoryId, categoryName: $categoryName, description: $description, county: $county, neighbourhood: $neighbourhood, address: $address, phone: $phone, whatsappNumber: $whatsappNumber, profilePhotoUrl: $profilePhotoUrl, isPublished: $isPublished, verificationStatus: $verificationStatus, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ProviderBusinessCopyWith<$Res> implements $ProviderBusinessCopyWith<$Res> {
  factory _$ProviderBusinessCopyWith(_ProviderBusiness value, $Res Function(_ProviderBusiness) _then) = __$ProviderBusinessCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'category_id') String categoryId,@JsonKey(name: 'category_name') String categoryName, String? description, String? county, String? neighbourhood, String? address, String? phone,@JsonKey(name: 'whatsapp_number') String? whatsappNumber,@JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,@JsonKey(name: 'is_published') bool isPublished,@JsonKey(name: 'verification_status') String verificationStatus,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$ProviderBusinessCopyWithImpl<$Res>
    implements _$ProviderBusinessCopyWith<$Res> {
  __$ProviderBusinessCopyWithImpl(this._self, this._then);

  final _ProviderBusiness _self;
  final $Res Function(_ProviderBusiness) _then;

/// Create a copy of ProviderBusiness
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? categoryId = null,Object? categoryName = null,Object? description = freezed,Object? county = freezed,Object? neighbourhood = freezed,Object? address = freezed,Object? phone = freezed,Object? whatsappNumber = freezed,Object? profilePhotoUrl = freezed,Object? isPublished = null,Object? verificationStatus = null,Object? createdAt = null,}) {
  return _then(_ProviderBusiness(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,county: freezed == county ? _self.county : county // ignore: cast_nullable_to_non_nullable
as String?,neighbourhood: freezed == neighbourhood ? _self.neighbourhood : neighbourhood // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,whatsappNumber: freezed == whatsappNumber ? _self.whatsappNumber : whatsappNumber // ignore: cast_nullable_to_non_nullable
as String?,profilePhotoUrl: freezed == profilePhotoUrl ? _self.profilePhotoUrl : profilePhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,verificationStatus: null == verificationStatus ? _self.verificationStatus : verificationStatus // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
