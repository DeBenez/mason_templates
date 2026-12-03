---
name: get-it-di
description: Register and resolve application dependencies using the starter's GetIt composition root.
---

# GetIt dependency injection

- Keep registration in `lib/app/di/` for the standalone layout. In the Melos layout, keep it in `packages/app_bootstrap`.
- Register long-lived infrastructure and repositories as lazy singletons when they have no per-use state.
- Register Cubits as factories so each route or feature owns its state lifecycle.
- Pass dependencies through constructors. Domain objects and feature logic must not call the global locator.
- When changing a registration, check its lifecycle and update locator-focused tests if the graph changes.
