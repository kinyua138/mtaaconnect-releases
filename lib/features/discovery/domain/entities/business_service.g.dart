// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessService _$BusinessServiceFromJson(Map<String, dynamic> json) =>
    _BusinessService(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      priceAmount: (json['price_amount'] as num?)?.toDouble(),
      priceCurrency: json['price_currency'] as String? ?? 'KES',
      priceUnit: json['price_unit'] as String?,
      isActive: json['is_active'] as bool? ?? true,
    );

Map<String, dynamic> _$BusinessServiceToJson(_BusinessService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'price_amount': instance.priceAmount,
      'price_currency': instance.priceCurrency,
      'price_unit': instance.priceUnit,
      'is_active': instance.isActive,
    };
