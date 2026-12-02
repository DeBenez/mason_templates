# {{project_name}}

{{project_description}}

## Getting started

Create the platform projects once, then fetch packages and run the app:

```sh
flutter create --no-pub --platforms android,ios,web --org {{organization}} --project-name {{project_name}} .
flutter pub get
flutter run
```

The sample tasks feature uses in-memory data and works without a backend. When adding API-backed features, provide the base URL with `--dart-define=API_BASE_URL=https://api.example.com`.

## Structure

- `lib/features/tasks/domain`: task entity, repository contract, and use case.
- `lib/features/tasks/data`: local data source and repository implementation.
- `lib/features/tasks/presentation`: Cubit, state, and screen.
- `lib/core`: shared result types, failures, and Dio configuration.
- `lib/app`: application routes and GetIt composition root.

Expected failures use `Either<AppFailure, T>`. Domain code does not depend on Flutter, Dio, or GetIt. Add dependencies through constructors and register them in `lib/app/di/`.

## Checks

```sh
dart format --set-exit-if-changed .
flutter analyze
flutter test
```

Agent guidance is in `AGENTS.md`, Copilot instructions are in `.github/copilot-instructions.md`, and focused workflows are in `skills/`.
