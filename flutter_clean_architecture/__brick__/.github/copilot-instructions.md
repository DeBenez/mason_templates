# Copilot instructions

This Flutter app uses feature-first Clean Architecture. Keep domain code independent of Flutter, Dio, and GetIt; keep I/O in data implementations; keep Cubit state and widgets in presentation. Use constructor injection and register dependencies in `lib/app/di/`.

Expected failures use `Either<AppFailure, T>`. Convert expected I/O failures at the data boundary and handle both branches in Cubits. Add focused tests and keep tests independent of live services.

See `AGENTS.md` for repository guidance and `skills/` for architecture, Cubit, GetIt, error handling, API, routing, test, and Conventional Commit workflows.
