import 'package:catalog/catalog.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

import 'di.dart';
import 'locale_cubit.dart';

String _servicesLocation({String? category, String? query}) => Uri(
  path: '/services',
  queryParameters: {
    'category': ?category,
    if (query != null && query.trim().isNotEmpty) 'q': query.trim(),
  },
).toString();

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<CatalogBloc>()..add(const CatalogStarted()),
        child: HomePage(
          actions: const [_LanguageToggle()],
          onSearch: (q) => context.push(_servicesLocation(query: q)),
          onCategoryTap: (id) => context.push(_servicesLocation(category: id)),
          onSeeAll: () => context.push(_servicesLocation()),
        ),
      ),
    ),
    GoRoute(
      path: '/services',
      builder: (context, state) {
        final params = state.uri.queryParameters;
        return BlocProvider(
          create: (_) => getIt<CatalogBloc>()
            ..add(
              CatalogStarted(
                categoryId: params['category'],
                query: params['q'] ?? '',
              ),
            ),
          child: const ServiceListPage(),
        );
      },
    ),
  ],
);

class _LanguageToggle extends StatelessWidget {
  const _LanguageToggle();

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: context.read<LocaleCubit>().toggle,
    child: Text(AppLocalizations.of(context).languageToggle),
  );
}
