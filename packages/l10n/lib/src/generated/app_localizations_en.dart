// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Wasla';

  @override
  String get languageToggle => 'العربية';

  @override
  String get homeGreeting => 'What do you need today?';

  @override
  String get searchHint => 'Search services';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get featuredTitle => 'Featured services';

  @override
  String get seeAll => 'See all';

  @override
  String get servicesTitle => 'Services';

  @override
  String get allCategories => 'All';

  @override
  String get noResults => 'No services match your search.';

  @override
  String get loadError => 'Couldn\'t load services.';

  @override
  String get retry => 'Retry';

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String priceFrom(num price) {
    final intl.NumberFormat priceNumberFormat = intl.NumberFormat.currency(
      locale: localeName,
      name: 'EGP',
      decimalDigits: 0,
    );
    final String priceString = priceNumberFormat.format(price);

    return 'From $priceString';
  }
}
