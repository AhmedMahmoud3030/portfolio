import 'service.dart';
import 'service_category.dart';

/// Source of the service catalogue. Throws `Failure` when it cannot load.
abstract interface class CatalogRepository {
  Future<List<ServiceCategory>> getCategories();
  Future<List<Service>> getServices();
}
