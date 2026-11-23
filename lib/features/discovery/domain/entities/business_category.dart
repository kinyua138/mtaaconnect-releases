import 'package:freezed_annotation/freezed_annotation.dart';

part 'business_category.freezed.dart';
part 'business_category.g.dart';

@freezed
abstract class BusinessCategory with _$BusinessCategory {
  const factory BusinessCategory({
    required String id,
    required String slug,
    required String name,
    @JsonKey(name: 'icon_key') @Default('store') String iconKey,
    @JsonKey(name: 'sort_order') @Default(0) int sortOrder,
  }) = _BusinessCategory;

  factory BusinessCategory.fromJson(Map<String, dynamic> json) =>
      _$BusinessCategoryFromJson(json);
}
