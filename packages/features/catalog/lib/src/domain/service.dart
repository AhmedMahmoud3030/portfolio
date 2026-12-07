import 'package:freezed_annotation/freezed_annotation.dart';

part 'service.freezed.dart';
part 'service.g.dart';

@freezed
abstract class Service with _$Service {
  const factory Service({
    required String id,
    @JsonKey(name: 'category') required String categoryId,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_ar') required String titleAr,
    required num basePrice,
    required int durationMin,
    @Default(false) bool featured,
  }) = _Service;

  const Service._();

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);

  String title(String languageCode) => languageCode == 'ar' ? titleAr : titleEn;

  /// Case-insensitive match against both the English and Arabic titles.
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return q.isEmpty ||
        titleEn.toLowerCase().contains(q) ||
        titleAr.contains(q);
  }
}
