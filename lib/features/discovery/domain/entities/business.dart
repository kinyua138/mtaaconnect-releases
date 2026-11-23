import 'package:freezed_annotation/freezed_annotation.dart';
import 'business_service.dart';

part 'business.freezed.dart';
part 'business.g.dart';

@freezed
abstract class Business with _$Business {
  const factory Business({
    required String id,
    required String name,
    String? description,
    @JsonKey(name: 'category_id') required String categoryId,
    @JsonKey(name: 'category_name') required String categoryName,
    @JsonKey(name: 'category_icon_key')
    @Default('store')
    String categoryIconKey,
    String? county,
    String? neighbourhood,
    String? address,
    String? phone,
    @JsonKey(name: 'whatsapp_number') String? whatsappNumber,
    @JsonKey(name: 'profile_photo_url') String? profilePhotoUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @Default(<BusinessService>[]) List<BusinessService> services,
  }) = _Business;

  factory Business.fromJson(Map<String, dynamic> json) =>
      _$BusinessFromJson(json);
}
