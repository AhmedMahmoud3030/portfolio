import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/catalog_repository.dart';
import '../../domain/service.dart';
import '../../domain/service_category.dart';

part 'catalog_bloc.freezed.dart';
part 'catalog_event.dart';
part 'catalog_state.dart';

@injectable
class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc(this._repository) : super(const CatalogState()) {
    on<CatalogStarted>(_onStarted);
    on<CatalogQueryChanged>((e, emit) => emit(state.copyWith(query: e.query)));
    on<CatalogCategorySelected>(
      (e, emit) => emit(state.copyWith(categoryId: e.categoryId)),
    );
  }

  final CatalogRepository _repository;

  Future<void> _onStarted(
    CatalogStarted event,
    Emitter<CatalogState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CatalogStatus.loading,
        categoryId: event.categoryId,
        query: event.query,
      ),
    );
    try {
      final (categories, services) = await (
        _repository.getCategories(),
        _repository.getServices(),
      ).wait;
      emit(
        state.copyWith(
          status: CatalogStatus.success,
          categories: categories,
          services: services,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: CatalogStatus.failure));
    }
  }
}
