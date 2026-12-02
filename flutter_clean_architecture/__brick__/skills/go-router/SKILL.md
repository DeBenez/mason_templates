---
name: go-router
description: Add or change app routes while keeping navigation configuration at the application boundary.
---

# GoRouter

- Keep route declarations in `lib/app/app_router.dart` for standalone apps and `packages/app_bootstrap` for Melos apps.
- Construct route-scoped Cubits with `BlocProvider` and GetIt factories; do not make presentation state a global singleton.
- Keep route builders focused on wiring and screen selection. Put feature behavior in the feature layer.
- Update route tests when changing redirects, paths, or route-scoped dependency creation.
