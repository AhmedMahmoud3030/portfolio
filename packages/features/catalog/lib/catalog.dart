/// Service catalogue feature: home and service list with search and filters.
library;

export 'src/di/catalog_module.module.dart' show CatalogPackageModule;
export 'src/domain/catalog_repository.dart';
export 'src/domain/service.dart';
export 'src/domain/service_category.dart';
export 'src/presentation/bloc/catalog_bloc.dart';
export 'src/presentation/pages/home_page.dart';
export 'src/presentation/pages/service_list_page.dart';
