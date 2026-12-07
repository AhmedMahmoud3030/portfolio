import 'package:design_system/design_system.dart';
import 'package:l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/catalog_status_view.dart';
import '../widgets/category_icon.dart';
import '../widgets/service_tile.dart';

/// Home: greeting, search, categories and featured services.
/// Expects a [CatalogBloc] above it; navigation is left to the app.
class HomePage extends StatelessWidget {
  const HomePage({
    required this.onSearch,
    required this.onCategoryTap,
    required this.onSeeAll,
    this.actions = const [],
    super.key,
  });

  final ValueChanged<String> onSearch;
  final ValueChanged<String> onCategoryTap;
  final VoidCallback onSeeAll;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle), actions: actions),
      body: CatalogStatusView(
        builder: (context, state) => ListView(
          padding: const EdgeInsets.all(WaslaSpacing.md),
          children: [
            Text(l10n.homeGreeting, style: text.headlineSmall),
            const SizedBox(height: WaslaSpacing.md),
            TextField(
              textInputAction: TextInputAction.search,
              onSubmitted: onSearch,
              decoration: InputDecoration(
                hintText: l10n.searchHint,
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            const SizedBox(height: WaslaSpacing.lg),
            Text(l10n.categoriesTitle, style: text.titleMedium),
            const SizedBox(height: WaslaSpacing.sm),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: WaslaSpacing.sm,
              crossAxisSpacing: WaslaSpacing.sm,
              children: [
                for (final c in state.categories)
                  _CategoryCard(
                    icon: categoryIcon(c.icon),
                    label: c.name(l10n.localeName),
                    onTap: () => onCategoryTap(c.id),
                  ),
              ],
            ),
            const SizedBox(height: WaslaSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: Text(l10n.featuredTitle, style: text.titleMedium),
                ),
                TextButton(onPressed: onSeeAll, child: Text(l10n.seeAll)),
              ],
            ),
            for (final s in state.featured)
              Padding(
                padding: const EdgeInsets.only(bottom: WaslaSpacing.sm),
                child: ServiceTile(
                  service: s,
                  iconKey: state.categoryOf(s)?.icon,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(WaslaSpacing.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: scheme.primary),
              const SizedBox(height: WaslaSpacing.sm),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
