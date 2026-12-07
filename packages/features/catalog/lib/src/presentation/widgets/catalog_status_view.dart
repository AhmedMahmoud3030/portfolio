import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/catalog_bloc.dart';

/// Shows loading and error states, and [builder] once the catalogue loaded.
class CatalogStatusView extends StatelessWidget {
  const CatalogStatusView({required this.builder, super.key});

  final Widget Function(BuildContext context, CatalogState state) builder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) => switch (state.status) {
        CatalogStatus.initial || CatalogStatus.loading => const Center(
          child: CircularProgressIndicator(),
        ),
        CatalogStatus.failure => _Error(
          onRetry: () => context.read<CatalogBloc>().add(
            CatalogStarted(categoryId: state.categoryId, query: state.query),
          ),
        ),
        CatalogStatus.success => builder(context, state),
      },
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.loadError),
          const SizedBox(height: 8),
          FilledButton.tonal(onPressed: onRetry, child: Text(l10n.retry)),
        ],
      ),
    );
  }
}
