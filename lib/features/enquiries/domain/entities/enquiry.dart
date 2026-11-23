import 'package:freezed_annotation/freezed_annotation.dart';

part 'enquiry.freezed.dart';
part 'enquiry.g.dart';

@freezed
abstract class Enquiry with _$Enquiry {
  const factory Enquiry({
    required String id,
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(name: 'business_id') required String businessId,
    @JsonKey(name: 'service_id') String? serviceId,
    required String message,
    @Default('pending') String status,
    @JsonKey(name: 'business_name') required String businessName,
    @JsonKey(name: 'service_name') String? serviceName,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _Enquiry;

  factory Enquiry.fromJson(Map<String, dynamic> json) =>
      _$EnquiryFromJson(json);
}
