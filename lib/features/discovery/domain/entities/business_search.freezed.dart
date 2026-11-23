// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_search.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BusinessSearch {

 String? get query;@JsonKey(includeToJson: false) String? get categoryId; String? get county; String? get neighbourhood;@JsonKey(includeToJson: false) String? get businessId; int get limit; int get offset;
/// Create a copy of BusinessSearch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessSearchCopyWith<BusinessSearch> get copyWith => _$BusinessSearchCopyWithImpl<BusinessSearch>(this as BusinessSearch, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessSearch&&(identical(other.query, query) || other.query == query)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.county, county) || other.county == county)&&(identical(other.neighbourhood, neighbourhood) || other.neighbourhood == neighbourhood)&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset));
}


@override
int get hashCode => Object.hash(runtimeType,query,categoryId,county,neighbourhood,businessId,limit,offset);

@override
String toString() {
  return 'BusinessSearch(query: $query, categoryId: $categoryId, county: $county, neighbourhood: $neighbourhood, businessId: $businessId, limit: $limit, offset: $offset)';
}


}

/// @nodoc
abstract mixin class $BusinessSearchCopyWith<$Res>  {
  factory $BusinessSearchCopyWith(BusinessSearch value, $Res Function(BusinessSearch) _then) = _$BusinessSearchCopyWithImpl;
@useResult
$Res call({
 String? query,@JsonKey(includeToJson: false) String? categoryId, String? county, String? neighbourhood,@JsonKey(includeToJson: false) String? businessId, int limit, int offset
});




}
/// @nodoc
class _$BusinessSearchCopyWithImpl<$Res>
    implements $BusinessSearchCopyWith<$Res> {
  _$BusinessSearchCopyWithImpl(this._self, this._then);

  final BusinessSearch _self;
  final $Res Function(BusinessSearch) _then;

/// Create a copy of BusinessSearch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = freezed,Object? categoryId = freezed,Object? county = freezed,Object? neighbourhood = freezed,Object? businessId = freezed,Object? limit = null,Object? offset = null,}) {
  return _then(_self.copyWith(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,county: freezed == county ? _self.county : county // ignore: cast_nullable_to_non_nullable
as String?,neighbourhood: freezed == neighbourhood ? _self.neighbourhood : neighbourhood // ignore: cast_nullable_to_non_nullable
as String?,businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessSearch].
extension BusinessSearchPatterns on BusinessSearch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessSearch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessSearch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessSearch value)  $default,){
final _that = this;
switch (_that) {
case _BusinessSearch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessSearch value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessSearch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? query, @JsonKey(includeToJson: false)  String? categoryId,  String? county,  String? neighbourhood, @JsonKey(includeToJson: false)  String? businessId,  int limit,  int offset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessSearch() when $default != null:
return $default(_that.query,_that.categoryId,_that.county,_that.neighbourhood,_that.businessId,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? query, @JsonKey(includeToJson: false)  String? categoryId,  String? county,  String? neighbourhood, @JsonKey(includeToJson: false)  String? businessId,  int limit,  int offset)  $default,) {final _that = this;
switch (_that) {
case _BusinessSearch():
return $default(_that.query,_that.categoryId,_that.county,_that.neighbourhood,_that.businessId,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? query, @JsonKey(includeToJson: false)  String? categoryId,  String? county,  String? neighbourhood, @JsonKey(includeToJson: false)  String? businessId,  int limit,  int offset)?  $default,) {final _that = this;
switch (_that) {
case _BusinessSearch() when $default != null:
return $default(_that.query,_that.categoryId,_that.county,_that.neighbourhood,_that.businessId,_that.limit,_that.offset);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessSearch implements BusinessSearch {
  const _BusinessSearch({this.query, @JsonKey(includeToJson: false) this.categoryId, this.county, this.neighbourhood, @JsonKey(includeToJson: false) this.businessId, this.limit = 20, this.offset = 0});
  

@override final  String? query;
@override@JsonKey(includeToJson: false) final  String? categoryId;
@override final  String? county;
@override final  String? neighbourhood;
@override@JsonKey(includeToJson: false) final  String? businessId;
@override@JsonKey() final  int limit;
@override@JsonKey() final  int offset;

/// Create a copy of BusinessSearch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessSearchCopyWith<_BusinessSearch> get copyWith => __$BusinessSearchCopyWithImpl<_BusinessSearch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessSearch&&(identical(other.query, query) || other.query == query)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.county, county) || other.county == county)&&(identical(other.neighbourhood, neighbourhood) || other.neighbourhood == neighbourhood)&&(identical(other.businessId, businessId) || other.businessId == businessId)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset));
}


@override
int get hashCode => Object.hash(runtimeType,query,categoryId,county,neighbourhood,businessId,limit,offset);

@override
String toString() {
  return 'BusinessSearch(query: $query, categoryId: $categoryId, county: $county, neighbourhood: $neighbourhood, businessId: $businessId, limit: $limit, offset: $offset)';
}


}

/// @nodoc
abstract mixin class _$BusinessSearchCopyWith<$Res> implements $BusinessSearchCopyWith<$Res> {
  factory _$BusinessSearchCopyWith(_BusinessSearch value, $Res Function(_BusinessSearch) _then) = __$BusinessSearchCopyWithImpl;
@override @useResult
$Res call({
 String? query,@JsonKey(includeToJson: false) String? categoryId, String? county, String? neighbourhood,@JsonKey(includeToJson: false) String? businessId, int limit, int offset
});




}
/// @nodoc
class __$BusinessSearchCopyWithImpl<$Res>
    implements _$BusinessSearchCopyWith<$Res> {
  __$BusinessSearchCopyWithImpl(this._self, this._then);

  final _BusinessSearch _self;
  final $Res Function(_BusinessSearch) _then;

/// Create a copy of BusinessSearch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = freezed,Object? categoryId = freezed,Object? county = freezed,Object? neighbourhood = freezed,Object? businessId = freezed,Object? limit = null,Object? offset = null,}) {
  return _then(_BusinessSearch(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,county: freezed == county ? _self.county : county // ignore: cast_nullable_to_non_nullable
as String?,neighbourhood: freezed == neighbourhood ? _self.neighbourhood : neighbourhood // ignore: cast_nullable_to_non_nullable
as String?,businessId: freezed == businessId ? _self.businessId : businessId // ignore: cast_nullable_to_non_nullable
as String?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
