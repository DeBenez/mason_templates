---
name: fpdart-error-handling
description: Model and propagate expected feature failures with the starter's fpdart Either result type.
---

# Typed results and failures

- Use `AppResult<T>` (`Either<AppFailure, T>`) for expected failures crossing a repository boundary.
- Keep `AppFailure` framework-independent and carry a useful, safe message or typed cause.
- Convert expected I/O failures in data implementations. Do not catch programming errors or silently turn every exception into a success value.
- Use `fold` at the Cubit or presentation boundary and emit explicit success and failure states.
- Test both `Right` and `Left` paths. Avoid throwing expected errors through the domain layer.
