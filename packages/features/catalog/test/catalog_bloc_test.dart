import 'package:bloc_test/bloc_test.dart';
import 'package:catalog/catalog.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements CatalogRepository {}

const _cleaning = ServiceCategory(
  id: 'cleaning',
  nameEn: 'Cleaning',
  nameAr: 'تنظيف',
  icon: 'cleaning',
);
const _deepClean = Service(
  id: 's1',
  categoryId: 'cleaning',
  titleEn: 'Home deep cleaning',
  titleAr: 'تنظيف شامل للمنزل',
  basePrice: 650,
  durationMin: 240,
  featured: true,
);
const _leak = Service(
  id: 's4',
  categoryId: 'plumbing',
  titleEn: 'Leak repair',
  titleAr: 'إصلاح تسريب',
  basePrice: 200,
  durationMin: 60,
);

void main() {
  late _MockRepository repository;

  setUp(() {
    repository = _MockRepository();
    when(repository.getCategories).thenAnswer((_) async => [_cleaning]);
    when(repository.getServices).thenAnswer((_) async => [_deepClean, _leak]);
  });

  const loaded = CatalogState(
    status: CatalogStatus.success,
    categories: [_cleaning],
    services: [_deepClean, _leak],
  );

  blocTest<CatalogBloc, CatalogState>(
    'loads categories and services',
    build: () => CatalogBloc(repository),
    act: (bloc) => bloc.add(const CatalogStarted()),
    expect: () => [const CatalogState(status: CatalogStatus.loading), loaded],
  );

  blocTest<CatalogBloc, CatalogState>(
    'keeps the starting filter from a deep link',
    build: () => CatalogBloc(repository),
    act: (bloc) =>
        bloc.add(const CatalogStarted(categoryId: 'plumbing', query: 'leak')),
    skip: 1,
    expect: () => [loaded.copyWith(categoryId: 'plumbing', query: 'leak')],
    verify: (bloc) => expect(bloc.state.visibleServices, [_leak]),
  );

  blocTest<CatalogBloc, CatalogState>(
    'emits failure when the repository throws',
    build: () {
      when(repository.getServices).thenThrow(const Failure('offline'));
      return CatalogBloc(repository);
    },
    act: (bloc) => bloc.add(const CatalogStarted()),
    expect: () => [
      const CatalogState(status: CatalogStatus.loading),
      const CatalogState(status: CatalogStatus.failure),
    ],
  );

  blocTest<CatalogBloc, CatalogState>(
    'filters by category and clears the filter with null',
    build: () => CatalogBloc(repository),
    seed: () => loaded,
    act: (bloc) => bloc
      ..add(const CatalogCategorySelected('cleaning'))
      ..add(const CatalogCategorySelected(null)),
    expect: () => [loaded.copyWith(categoryId: 'cleaning'), loaded],
  );

  group('visibleServices', () {
    test('matches English case-insensitively', () {
      expect(loaded.copyWith(query: 'LEAK').visibleServices, [_leak]);
    });

    test('matches Arabic titles', () {
      expect(loaded.copyWith(query: 'تنظيف').visibleServices, [_deepClean]);
    });

    test('combines category and query', () {
      final state = loaded.copyWith(categoryId: 'cleaning', query: 'leak');
      expect(state.visibleServices, isEmpty);
    });
  });

  test('featured returns only featured services', () {
    expect(loaded.featured, [_deepClean]);
  });
}
