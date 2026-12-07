// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'وصلة';

  @override
  String get languageToggle => 'English';

  @override
  String get homeGreeting => 'ماذا تحتاج اليوم؟';

  @override
  String get searchHint => 'ابحث عن خدمة';

  @override
  String get categoriesTitle => 'الفئات';

  @override
  String get featuredTitle => 'خدمات مميزة';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get servicesTitle => 'الخدمات';

  @override
  String get allCategories => 'الكل';

  @override
  String get noResults => 'لا توجد خدمات مطابقة لبحثك.';

  @override
  String get loadError => 'تعذّر تحميل الخدمات.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String durationMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String priceFrom(num price) {
    final intl.NumberFormat priceNumberFormat = intl.NumberFormat.currency(
      locale: localeName,
      name: 'EGP',
      decimalDigits: 0,
    );
    final String priceString = priceNumberFormat.format(price);

    return 'يبدأ من $priceString';
  }
}
