import 'package:catalog/catalog.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'di.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  externalPackageModulesBefore: [ExternalModule(CatalogPackageModule)],
)
Future<void> configureDependencies() async {
  await getIt.init();
}
