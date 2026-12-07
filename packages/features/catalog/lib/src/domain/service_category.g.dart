// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceCategory _$ServiceCategoryFromJson(Map<String, dynamic> json) =>
    _ServiceCategory(
      id: json['id'] as String,
      nameEn: json['name_en'] as String,
      nameAr: json['name_ar'] as String,
      icon: json['icon'] as String,
    );

Map<String, dynamic> _$ServiceCategoryToJson(_ServiceCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'icon': instance.icon,
    };
