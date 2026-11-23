import 'package:freezed_annotation/freezed_annotation.dart';

part 'business_service.freezed.dart';
part 'business_service.g.dart';

@freezed
abstract class BusinessService with _$BusinessService {
  const factory BusinessService({
    required String id,
    required String name,
    String? description,
    @JsonKey(name: 'price_amount') double? priceAmount,
    @JsonKey(name: 'price_currency') @Default('KES') String priceCurrency,
    @JsonKey(name: 'price_unit') String? priceUnit,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
  }) = _BusinessService;

  factory BusinessService.fromJson(Map<String, dynamic> json) =>
      _$BusinessServiceFromJson(json);
}
