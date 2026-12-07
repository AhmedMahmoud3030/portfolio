import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_category.freezed.dart';
part 'service_category.g.dart';

@freezed
abstract class ServiceCategory with _$ServiceCategory {
  const factory ServiceCategory({
    required String id,
    @JsonKey(name: 'name_en') required String nameEn,
    @JsonKey(name: 'name_ar') required String nameAr,
    required String icon,
  }) = _ServiceCategory;

  const ServiceCategory._();

  factory ServiceCategory.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryFromJson(json);

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;
}
