---
name: flutter-test-workflow
description: Choose and run focused Flutter checks for the generated app or Melos workspace.
---

# Flutter test workflow

- Format changed Dart files, then run `flutter analyze` and the focused test suite.
- Test use cases with fake repository contracts; test Cubit loading, success, and failure states with `bloc_test`.
- Keep unit and widget tests deterministic. Use local fakes or mocked Dio adapters instead of network calls.
- For a Melos workspace, use `dart run melos run check` to analyze and test all workspace packages and apps.
- Investigate analyzer and test failures rather than suppressing them broadly.
