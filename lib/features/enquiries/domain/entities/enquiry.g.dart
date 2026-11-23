// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enquiry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Enquiry _$EnquiryFromJson(Map<String, dynamic> json) => _Enquiry(
  id: json['id'] as String,
  customerId: json['customer_id'] as String,
  businessId: json['business_id'] as String,
  serviceId: json['service_id'] as String?,
  message: json['message'] as String,
  status: json['status'] as String? ?? 'pending',
  businessName: json['business_name'] as String,
  serviceName: json['service_name'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$EnquiryToJson(_Enquiry instance) => <String, dynamic>{
  'id': instance.id,
  'customer_id': instance.customerId,
  'business_id': instance.businessId,
  'service_id': instance.serviceId,
  'message': instance.message,
  'status': instance.status,
  'business_name': instance.businessName,
  'service_name': instance.serviceName,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};
