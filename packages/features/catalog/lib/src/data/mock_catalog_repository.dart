import 'dart:convert';

import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../domain/catalog_repository.dart';
import '../domain/service.dart';
import '../domain/service_category.dart';

/// Phase 1 data source: reads the seeded catalogue bundled with this package.
@LazySingleton(as: CatalogRepository)
class MockCatalogRepository implements CatalogRepository {
  MockCatalogRepository() : _bundle = rootBundle;

  @visibleForTesting
  MockCatalogRepository.withBundle(this._bundle);

  static const seedPath = 'packages/catalog/assets/seed/catalog.json';

  final AssetBundle _bundle;
  Map<String, dynamic>? _seed;

  @override
  Future<List<ServiceCategory>> getCategories() async =>
      _list('categories', ServiceCategory.fromJson);

  @override
  Future<List<Service>> getServices() async =>
      _list('services', Service.fromJson);

  Future<List<T>> _list<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      _seed ??= jsonDecode(
        await _bundle.loadString(seedPath),
      ) as Map<String, dynamic>;
      return (_seed![key] as List)
          .map((e) => fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Failure('Could not load $key', e);
    }
  }
}
