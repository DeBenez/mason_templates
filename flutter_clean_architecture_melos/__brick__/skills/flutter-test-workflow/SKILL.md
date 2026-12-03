---
name: flutter-test-workflow
description: Choose and run focused Flutter checks for the generated app or Melos workspace.
---

# Flutter test workflow

- Start with the smallest useful test boundary: use case, repository mapping, Cubit behavior, or rendered widget.
- Structure tests around one behavior with clear setup, action, and assertions; assert the complete result or state sequence.
- Test both `Right` and `Left` outcomes for use cases and repository contracts. Verify data-layer exceptions become the expected `AppFailure`.
- Inject in-memory fakes through constructors. Mock only when an interaction itself is part of the behavior being tested.
- Use `bloc_test` for Cubit loading, success, and failure transitions. Check the initial state when it is part of the contract.
- Keep tests deterministic and offline. Use fake data sources or Dio adapters; never require a live backend.
- Use widget tests for user-visible rendering and interaction, not to repeat implementation details already covered by unit tests.
- Format changed Dart files, then run `flutter analyze` and the focused test suite.
- For a Melos workspace, use `dart run melos run check` to analyze and test all workspace packages and apps.
- Investigate analyzer and test failures rather than suppressing them broadly.
