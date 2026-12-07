// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Service _$ServiceFromJson(Map<String, dynamic> json) => _Service(
  id: json['id'] as String,
  categoryId: json['category'] as String,
  titleEn: json['title_en'] as String,
  titleAr: json['title_ar'] as String,
  basePrice: json['basePrice'] as num,
  durationMin: (json['durationMin'] as num).toInt(),
  featured: json['featured'] as bool? ?? false,
);

Map<String, dynamic> _$ServiceToJson(_Service instance) => <String, dynamic>{
  'id': instance.id,
  'category': instance.categoryId,
  'title_en': instance.titleEn,
  'title_ar': instance.titleAr,
  'basePrice': instance.basePrice,
  'durationMin': instance.durationMin,
  'featured': instance.featured,
};
