import 'package:freezed_annotation/freezed_annotation.dart';

part 'business_search.freezed.dart';

@freezed
abstract class BusinessSearch with _$BusinessSearch {
  const factory BusinessSearch({
    String? query,
    @JsonKey(includeToJson: false) String? categoryId,
    String? county,
    String? neighbourhood,
    @JsonKey(includeToJson: false) String? businessId,
    @Default(20) int limit,
    @Default(0) int offset,
  }) = _BusinessSearch;
}
