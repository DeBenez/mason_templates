---
name: flutter-cubit
description: Add or change Cubits, states, and Bloc-driven UI in this Flutter starter.
---

# Cubit patterns

- Use Cubit for feature state; introduce event-based Bloc only when event semantics are needed.
- Keep states immutable and include every rendered value in equality.
- Inject use cases or repository contracts through the Cubit constructor. Do not resolve GetIt inside a Cubit.
- Keep transport handling, response mapping, and widget layout outside the Cubit.
- For async work, emit loading and then an explicit success or failure state. Handle both `Either` branches.
- Check `isClosed` before emitting after awaited work that may outlive the Cubit.
- Test the initial state and the complete loading, success, and failure sequence with `bloc_test` when the Cubit has observable state transitions.
- Drive Cubits through injected fakes; assert public states and values instead of private implementation details.
