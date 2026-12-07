import 'package:design_system/design_system.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/catalog_bloc.dart';
import '../widgets/catalog_status_view.dart';
import '../widgets/service_tile.dart';

/// Service list with search and a category filter.
/// Expects a [CatalogBloc] above it.
class ServiceListPage extends StatelessWidget {
  const ServiceListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.servicesTitle)),
      body: CatalogStatusView(
        builder: (context, state) {
          final bloc = context.read<CatalogBloc>();
          final services = state.visibleServices;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(WaslaSpacing.md),
                child: TextFormField(
                  initialValue: state.query,
                  textInputAction: TextInputAction.search,
                  onChanged: (q) => bloc.add(CatalogQueryChanged(q)),
                  decoration: InputDecoration(
                    hintText: l10n.searchHint,
                    prefixIcon: const Icon(Icons.search),
                  ),
                ),
              ),
              SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: WaslaSpacing.md,
                  ),
                  children: [
                    _Chip(
                      label: l10n.allCategories,
                      selected: state.categoryId == null,
                      onSelected: () =>
                          bloc.add(const CatalogCategorySelected(null)),
                    ),
                    for (final c in state.categories)
                      _Chip(
                        label: c.name(l10n.localeName),
                        selected: state.categoryId == c.id,
                        onSelected: () =>
                            bloc.add(CatalogCategorySelected(c.id)),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: services.isEmpty
                    ? Center(child: Text(l10n.noResults))
                    : ListView.separated(
                        padding: const EdgeInsets.all(WaslaSpacing.md),
                        itemCount: services.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: WaslaSpacing.sm),
                        itemBuilder: (context, i) => ServiceTile(
                          service: services[i],
                          iconKey: state.categoryOf(services[i])?.icon,
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: WaslaSpacing.sm),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onSelected(),
      ),
    );
  }
}
