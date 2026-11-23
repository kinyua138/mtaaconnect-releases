import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_business.freezed.dart';
part 'provider_business.g.dart';

@freezed
abstract class ProviderBusiness with _$ProviderBusiness {
  const factory ProviderBusiness({
    required String id,
    required String name,
    @JsonKey(name: 'category_id') required String categoryId,
    @JsonKey(name: 'category_name') required String categoryName,
    String? description,
    String? county,
    String? neighbourhood,
    String? address,
    String? phone,
    @JsonKey(name: 'whatsapp_number') String? whatsappNumber,
    @JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,
    @JsonKey(name: 'is_published') @Default(false) bool isPublished,
    @JsonKey(name: 'verification_status')
    @Default('pending')
    String verificationStatus,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ProviderBusiness;

  factory ProviderBusiness.fromJson(Map<String, dynamic> json) =>
      _$ProviderBusinessFromJson(json);
}
