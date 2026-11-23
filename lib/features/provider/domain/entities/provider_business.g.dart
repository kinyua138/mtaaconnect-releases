// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_business.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProviderBusiness _$ProviderBusinessFromJson(Map<String, dynamic> json) =>
    _ProviderBusiness(
      id: json['id'] as String,
      name: json['name'] as String,
      categoryId: json['category_id'] as String,
      categoryName: json['category_name'] as String,
      description: json['description'] as String?,
      county: json['county'] as String?,
      neighbourhood: json['neighbourhood'] as String?,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      whatsappNumber: json['whatsapp_number'] as String?,
      profilePhotoUrl: json['profile_photo_url'] as String?,
      isPublished: json['is_published'] as bool? ?? false,
      verificationStatus: json['verification_status'] as String? ?? 'pending',
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ProviderBusinessToJson(_ProviderBusiness instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'description': instance.description,
      'county': instance.county,
      'neighbourhood': instance.neighbourhood,
      'address': instance.address,
      'phone': instance.phone,
      'whatsapp_number': instance.whatsappNumber,
      'profile_photo_url': instance.profilePhotoUrl,
      'is_published': instance.isPublished,
      'verification_status': instance.verificationStatus,
      'created_at': instance.createdAt.toIso8601String(),
    };
