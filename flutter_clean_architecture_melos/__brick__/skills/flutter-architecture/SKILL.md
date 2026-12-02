---
name: flutter-architecture
description: Design or change features in this starter while preserving its Clean Architecture boundaries.
---

# Flutter feature architecture

Keep features independent from UI frameworks and transport details.

- Put entities, repository contracts, and use cases in `domain`.
- Put data sources, DTOs, mapping, and repository implementations in `data`.
- Put Cubits, immutable states, screens, and widgets in `presentation`.
- Keep dependencies pointing inward. Domain must not import Flutter, Dio, or GetIt.
- Add an abstraction only when it represents a real boundary or improves a required test; keep simple features simple.
- Inject dependencies through constructors and compose them at the app boundary.

For the Melos layout, features live in `packages/features` and shared framework-light types live in `packages/core`. See the workspace rules in `AGENTS.md`.
