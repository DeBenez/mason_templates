# Copilot instructions

This workspace uses feature-first Clean Architecture. Preserve the package direction `apps -> app_bootstrap -> features -> core`, and keep domain code independent of Flutter, Dio, and GetIt. Inject dependencies through constructors; register them in `packages/app_bootstrap`.

Expected failures use `Either<AppFailure, T>`. Convert expected I/O failures at the data boundary and handle both branches in Cubits. Add focused tests and keep tests independent of live services.

See `AGENTS.md` for workspace guidance and `skills/` for architecture, Cubit, GetIt, error handling, API, routing, test, and Conventional Commit workflows.
