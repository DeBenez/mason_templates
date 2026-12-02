# {{project_name}}

{{project_description}}

## Getting started

Create platform projects for the app, then resolve and bootstrap the workspace:

```sh
flutter create --no-pub --platforms android,ios,web --org {{organization}} --project-name {{project_name}} apps/{{project_name}}
flutter pub get
dart run melos bootstrap
dart run melos run check
```

Run the app from its directory:

```sh
cd apps/{{project_name}}
flutter run
```

The sample tasks feature uses in-memory data and works without a backend. When adding API-backed features, provide the base URL with `--dart-define=API_BASE_URL=https://api.example.com`.

## Workspace boundaries

- `apps/{{project_name}}`: Flutter platform host and app entry point.
- `packages/app_bootstrap`: GetIt registrations and GoRouter configuration.
- `packages/features`: feature domain, data, and presentation code.
- `packages/core`: shared result types, failures, and Dio configuration.

Dependencies point inward: the app uses bootstrap, bootstrap composes core and features, and features can depend on core. Domain code does not depend on Flutter, Dio, or GetIt. Feature dependencies are passed through constructors.

## Checks

```sh
dart run melos run check
```

Agent guidance is in `AGENTS.md`, Copilot instructions are in `.github/copilot-instructions.md`, and focused workflows are in `skills/`.
