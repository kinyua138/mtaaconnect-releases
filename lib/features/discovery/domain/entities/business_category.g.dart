// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessCategory _$BusinessCategoryFromJson(Map<String, dynamic> json) =>
    _BusinessCategory(
      id: json['id'] as String,
      slug: json['slug'] as String,
      name: json['name'] as String,
      iconKey: json['icon_key'] as String? ?? 'store',
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$BusinessCategoryToJson(_BusinessCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
      'icon_key': instance.iconKey,
      'sort_order': instance.sortOrder,
    };
