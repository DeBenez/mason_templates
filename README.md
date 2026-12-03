# Flutter Clean Architecture Mason Bricks

This repository provides two Flutter application starters and a generated standalone example with the same feature architecture and developer guidance:

| Brick | Generated layout |
| --- | --- |
| `flutter_clean_architecture` | A single Flutter app with feature-first Clean Architecture. |
| `flutter_clean_architecture_melos` | A Melos workspace with separate app, bootstrap, core, and feature packages. |

Both starters include Cubit, GetIt, `fpdart` `Either` results, Dio, GoRouter, Material UI, a fixed lint profile, agent instructions, and a small in-memory tasks feature. The sample starts without a backend. A Dio client reads its base URL from `API_BASE_URL` when you add API-backed features.

## Requirements

- Flutter 3.50.1 or newer with Dart 3.14.0 or newer.
- Mason CLI 0.1.4 or newer.

Save this as `mason_config.json` in the repository root and use it with either brick:

```json
{
  "project_name": "my_app",
  "project_description": "A Flutter application",
  "organization": "com.example"
}
```

## Generate a standalone app

```sh
mason get
mason make flutter_clean_architecture --config-path mason_config.json --output-dir ./my_app
cd my_app
flutter create --no-pub --platforms android,ios,web --org com.example --project-name my_app .
flutter pub get
flutter run
```

## Generate a Melos workspace

```sh
mason get
mason make flutter_clean_architecture_melos --config-path mason_config.json --output-dir ./my_app
cd my_app
flutter create --no-pub --platforms android,ios,web --org com.example --project-name my_app apps/my_app
flutter pub get
dart run melos bootstrap
dart run melos run check
```

Use a lowercase Dart package name with underscores for `project_name` and a reverse-DNS identifier for `organization`. Set the API base URL when running an API-backed project with `--dart-define=API_BASE_URL=https://api.example.com`.

## Architecture and agent guidance

Features keep domain entities, repository contracts, and use cases separate from data implementations and Cubit presentation. Expected failures use `Either<AppFailure, T>`. GetIt registrations live in the composition layer; feature code receives dependencies through constructors.

Generated projects include `AGENTS.md`, `.github/copilot-instructions.md`, and focused skills under `skills/` for architecture, Cubit, GetIt, error handling, API work, routing, tests, and Conventional Commits.

## Migration from the previous bricks

The old `initial_setup` and `lints_rules` brick names have been removed. Use `flutter_clean_architecture` for a standalone app or `flutter_clean_architecture_melos` for a workspace. The previous configurable lint toggles are replaced by a shared standard lint profile; edit the generated `analysis_options.yaml` when a project needs a local exception.

## Repository checks and dependency updates

Pull requests validate both bricks and the checked-in example through generation, dependency resolution, formatting, analysis, and tests. CI checks the minimum Flutter version and a Renovate-managed Flutter pin. Renovate opens weekly dependency, Flutter SDK, and GitHub Actions update PRs; updates are not merged automatically.

## Releases

Release the bricks together. Update both `brick.yaml` versions and add matching sections to both brick changelogs in the same pull request. Use SemVer: major for breaking generated-project or minimum-SDK changes, minor for additive template changes, and patch for fixes or documentation. After the pull request is merged, push a matching `vMAJOR.MINOR.PATCH` tag. GitHub validates the versions and changelog sections, then creates a release with notes from both bricks.
