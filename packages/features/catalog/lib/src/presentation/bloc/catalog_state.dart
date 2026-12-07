part of 'catalog_bloc.dart';

enum CatalogStatus { initial, loading, success, failure }

@freezed
abstract class CatalogState with _$CatalogState {
  const factory CatalogState({
    @Default(CatalogStatus.initial) CatalogStatus status,
    @Default(<ServiceCategory>[]) List<ServiceCategory> categories,
    @Default(<Service>[]) List<Service> services,
    @Default('') String query,
    String? categoryId,
  }) = _CatalogState;

  const CatalogState._();

  List<Service> get featured => services.where((s) => s.featured).toList();

  List<Service> get visibleServices => services
      .where((s) => categoryId == null || s.categoryId == categoryId)
      .where((s) => s.matches(query))
      .toList();

  ServiceCategory? categoryOf(Service service) =>
      categories.where((c) => c.id == service.categoryId).firstOrNull;
}
