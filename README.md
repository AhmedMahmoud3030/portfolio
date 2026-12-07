# Wasla

A services-and-delivery Flutter app: customers browse and book services in Arabic or English.

> Work in progress. Phase 1 (customer UI on mock data) is under way.

## Run it

Requires [FVM](https://fvm.app) and [Melos](https://melos.invertase.dev).

```bash
fvm install
melos bootstrap
cd apps/customer_app && fvm flutter run
```

## Structure

A Melos monorepo with clean architecture (data, domain, presentation) per feature.

```
apps/customer_app/          # wires packages together: DI, routing, locale
packages/core/              # shared failure type
packages/design_system/     # theme and tokens (light and dark)
packages/l10n/              # Arabic and English strings (ARB)
packages/features/catalog/  # home, service list, search and category filter
```

Stack: Flutter 3.50, flutter_bloc, get_it + injectable, go_router, freezed + json_serializable.

## Checks

```bash
melos run analyze
melos run test
```

## Roadmap

- [ ] Phase 1: customer UI on mock data (catalogue done; details, booking and cart next)
- [ ] Phase 2: Firebase, auth, provider app, push
- [ ] Phase 3: live tracking, chat, AI assistant
