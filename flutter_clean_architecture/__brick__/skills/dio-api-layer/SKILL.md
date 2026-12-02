---
name: dio-api-layer
description: Add API-backed data sources with the shared Dio configuration and typed repository results.
---

# Dio API layer

- Create Dio through the shared `createDio` factory and inject it into data sources; do not construct clients in Cubits or domain code.
- Read the endpoint base URL from `API_BASE_URL` and keep endpoint paths in data-layer code.
- Decode transport payloads into data-layer DTOs, then map them to domain entities before returning from a repository.
- Convert expected `DioException` cases into `AppFailure` at the data boundary; do not expose Dio types to domain or presentation.
- Test requests with an injected fake adapter or fake data source. Do not require a live backend in unit tests.
