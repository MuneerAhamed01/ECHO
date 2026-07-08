# di/

**Owner:** Infrastructure / DI  
**Status:** Implemented

## Purpose

Riverpod provider declarations for app-wide services (logger, analytics, storage, etc.).

## May contain

- `Provider` and `FutureProvider` declarations
- Provider override targets for bootstrap

## Must NOT contain

- Business logic or widget code
- Direct SDK calls (use infrastructure adapters)

## See also

- [docs/architecture/STATE_MANAGEMENT.md](../../../../docs/architecture/STATE_MANAGEMENT.md)
