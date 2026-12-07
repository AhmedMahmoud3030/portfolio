part of 'catalog_bloc.dart';

sealed class CatalogEvent {
  const CatalogEvent();
}

/// Loads the catalogue, optionally starting with a filter (e.g. from a deep link).
final class CatalogStarted extends CatalogEvent {
  const CatalogStarted({this.categoryId, this.query = ''});

  final String? categoryId;
  final String query;
}

final class CatalogQueryChanged extends CatalogEvent {
  const CatalogQueryChanged(this.query);

  final String query;
}

/// A null [categoryId] clears the category filter.
final class CatalogCategorySelected extends CatalogEvent {
  const CatalogCategorySelected(this.categoryId);

  final String? categoryId;
}
