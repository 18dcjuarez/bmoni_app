# BMONI — Flutter app (MXN → USD transfer slice)

Amount-entry + confirmation flow for an MXN → USD transfer, talking to the
BMONI NestJS backend. Live quote as you type, a clear confirmation breakdown,
and honest handling of the states this domain has: loading, network error,
invalid input, and an expired quote.

---

## Requirements

- Flutter (stable; developed on Flutter 3.x / Dart 3.x)
- The **backend running** (see the backend README). Default: `http://localhost:3000`.

## Run

The backend base URL is injected via `--dart-define` — nothing is hard-coded.

```bash
# iOS simulator (can reach the host's localhost):
flutter run

# Android emulator (localhost is the emulator itself — use 10.0.2.2 for the host):
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000

# Physical device: point at your machine's LAN IP, e.g.
flutter run --dart-define=API_BASE_URL=http://192.168.1.50:3000
```

> **Android note:** on the Android emulator, `localhost` resolves to the emulator,
> not your computer. Use `10.0.2.2`, which is the emulator's alias for the host.
> This is the #1 reason "it works on iOS but not Android" with a local backend.

## Test & analyze

```bash
flutter analyze     # 0 issues
flutter test
```

## Try the four states by hand

1. **Live quote** — type a valid amount (e.g. `1000`); the USD amount, rate, and
   fee update after a short debounce.
2. **Invalid input** — type `-5` or letters → validation error from the backend.
3. **Network error** — stop the backend, then type → network error message.
4. **Expired quote** — on the confirmation screen, wait for the countdown to hit
   0 (or let the backend's TTL lapse) → "Get a new quote".

---

## Architecture

Clean Architecture, one real feature (`transfer`) — no empty `auth/home`
scaffolding, since auth is explicitly out of scope.

```
lib/
  core/
    config/       app_config.dart        # base URL via --dart-define
    network/      api_client.dart         # Dio + timeouts
    navigation/   app_router.dart         # GoRouter
    error/        failures.dart           # typed Failure hierarchy
    utils/        result.dart, money.dart # sealed Result<T>, int-centavos Money
  features/transfer/
    domain/       entities/ (Quote, Transfer) + repositories/ (interface)
    data/         mappers, remote data source, repository impl
    presentation/ providers/ (DI + controllers) + screens/
```

- **State management:** Riverpod 3 (`Notifier` + `AsyncValue`).
- **Dependency injection:** the Riverpod provider graph _is_ the container. The
  repository is exposed as its **abstraction** (`TransferRepository`), so
  controllers never see the impl — swap or fake it in one line.
- **Money:** integer centavos end-to-end, mirroring the backend's
  `{ currency, minorUnits }`. Formatted with integer math — no floats, ever.
- **Idempotency-Key:** generated once at confirmation and reused on retries, so a
  dropped response never double-charges. A new confirmation session gets a fresh
  key via `autoDispose`.

```

```
