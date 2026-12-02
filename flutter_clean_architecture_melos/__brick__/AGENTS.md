# Agent guidance

Build on the existing workspace boundaries and keep changes small and testable.

- `apps/<app>` is the Flutter host; `packages/app_bootstrap` owns app composition and routes; `packages/features` owns feature layers; `packages/core` owns framework-light shared infrastructure.
- Keep entities, repository contracts, and use cases in feature `domain`; keep I/O and mapping in `data`; keep Cubit state and widgets in `presentation`.
- Keep domain independent of Flutter, Dio, and GetIt. Inject dependencies through constructors.
- Register application dependencies in `packages/app_bootstrap`. Register repositories and use cases with stable lifetimes; create Cubits as factories.
- Return `Either<AppFailure, T>` for expected failures. Convert expected I/O failures at the data boundary and handle both result branches in Cubits.
- Add focused tests for use cases, Cubit states, and data mapping. Use local fakes or mocked Dio adapters; tests must not require a live API.
- Run `dart run melos run check` before finishing.

Read the relevant skill before changing architecture, Cubit state, dependency registration, API calls, routing, tests, or commit messages:

- `skills/flutter-architecture/SKILL.md`
- `skills/flutter-cubit/SKILL.md`
- `skills/get-it-di/SKILL.md`
- `skills/fpdart-error-handling/SKILL.md`
- `skills/dio-api-layer/SKILL.md`
- `skills/go-router/SKILL.md`
- `skills/flutter-test-workflow/SKILL.md`
- `skills/conventional-commits/SKILL.md`
