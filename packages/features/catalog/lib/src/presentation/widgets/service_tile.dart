import 'package:design_system/design_system.dart';
import 'package:l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/service.dart';
import 'category_icon.dart';

class ServiceTile extends StatelessWidget {
  const ServiceTile({required this.service, this.iconKey, super.key});

  final Service service;
  final String? iconKey;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: WaslaSpacing.md,
          vertical: WaslaSpacing.xs,
        ),
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          foregroundColor: scheme.onPrimaryContainer,
          child: Icon(categoryIcon(iconKey)),
        ),
        title: Text(service.title(l10n.localeName)),
        subtitle: Text(l10n.durationMinutes(service.durationMin)),
        trailing: Text(
          l10n.priceFrom(service.basePrice),
          style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
