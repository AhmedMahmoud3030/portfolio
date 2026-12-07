import 'dart:io';

import 'package:catalog/src/data/mock_catalog_repository.dart';
import 'package:core/core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Serves the real seed file from disk, or fails when [fail] is set.
class _DiskBundle extends CachingAssetBundle {
  _DiskBundle({this.fail = false});

  final bool fail;

  @override
  Future<ByteData> load(String key) async {
    if (fail) throw StateError('missing $key');
    final path = key.replaceFirst('packages/catalog/', '');
    return ByteData.sublistView(await File(path).readAsBytes());
  }
}

void main() {
  test('parses the bundled seed catalogue', () async {
    final repository = MockCatalogRepository.withBundle(_DiskBundle());
    final categories = await repository.getCategories();
    final services = await repository.getServices();

    expect(categories, hasLength(6));
    expect(services, isNotEmpty);
    final ids = categories.map((c) => c.id).toSet();
    expect(services.every((s) => ids.contains(s.categoryId)), isTrue);
    expect(services.where((s) => s.featured), isNotEmpty);
  });

  test('throws Failure when the seed cannot be read', () {
    final repository = MockCatalogRepository.withBundle(
      _DiskBundle(fail: true),
    );
    expect(repository.getServices(), throwsA(isA<Failure>()));
  });
}
