// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Business _$BusinessFromJson(Map<String, dynamic> json) => _Business(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  categoryId: json['category_id'] as String,
  categoryName: json['category_name'] as String,
  categoryIconKey: json['category_icon_key'] as String? ?? 'store',
  county: json['county'] as String?,
  neighbourhood: json['neighbourhood'] as String?,
  address: json['address'] as String?,
  phone: json['phone'] as String?,
  whatsappNumber: json['whatsapp_number'] as String?,
  profilePhotoUrl: json['profile_photo_url'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  services:
      (json['services'] as List<dynamic>?)
          ?.map((e) => BusinessService.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BusinessService>[],
);

Map<String, dynamic> _$BusinessToJson(_Business instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'category_id': instance.categoryId,
  'category_name': instance.categoryName,
  'category_icon_key': instance.categoryIconKey,
  'county': instance.county,
  'neighbourhood': instance.neighbourhood,
  'address': instance.address,
  'phone': instance.phone,
  'whatsapp_number': instance.whatsappNumber,
  'profile_photo_url': instance.profilePhotoUrl,
  'created_at': instance.createdAt.toIso8601String(),
  'services': instance.services,
};
