# FieldBook

FieldBook is an offline-first Flutter application for recording field visits. A visit is saved locally before synchronization is attempted, allowing field agents to continue working without a network connection and synchronize their records when connectivity returns.

## Features

- Create visits with a shop name, outcome, notes, and an optional camera or gallery photo.
- Persist visits locally with Drift and display today's visits in newest-first order.
- Show synchronization state for each visit: pending, syncing, synced, or failed.
- Synchronize visits automatically on startup, connectivity restoration, and app resume.
- Retry failed synchronization manually or automatically with bounded exponential backoff.
- Delete visits, including removal from the pending synchronization queue and cleanup of local photos.
- Validate required visit fields and prevent duplicate submissions while saving.
- Provide a splash screen, GoRouter navigation, Material 3 styling, and toast feedback for important actions.

Optional capabilities implemented in this take-home version include photo attachments and visit deletion.

## Screenshots

Application screenshots are not currently included in this repository. No screenshots are referenced here to avoid documenting assets that are not available.

## Tech Stack

| Technology | Purpose |
| --- | --- |
| Flutter and Dart | Cross-platform application UI and application logic |
| Drift and drift_flutter | Local SQLite persistence and reactive queries |
| Dio | HTTP client and transport configuration |
| Retrofit | Typed API client generated on top of Dio |
| flutter_bloc / bloc | Presentation state management with `Cubit` |
| GetIt | Dependency injection and service registration |
| connectivity_plus | Connectivity monitoring |
| GoRouter | Application routing and splash-to-home navigation |
| image_picker | Camera and gallery photo selection |
| toastification | Success and failure toast notifications |
| Freezed and json_serializable | Generated supporting models and serialization |
| build_runner | Source-code generation for Drift, Retrofit, Freezed, and JSON serialization |

## Architecture

The project follows a feature-based Clean Architecture structure:

- `core/` contains shared database, networking, routing, theme, error, utility, and dependency-injection code.
- `features/visits/data/` contains Drift and Retrofit data sources, models, mappers, and the repository implementation.
- `features/visits/domain/` contains the `Visit` entity, enums, repository contract, and synchronization service.
- `features/visits/presentation/` contains the visit `Cubit`, pages, and reusable visit widgets.

The presentation layer depends on domain contracts rather than database or HTTP details. `VisitRepository` coordinates local and remote data sources, while `SyncService` owns synchronization orchestration. GetIt registers the database, API client, data sources, repository, network monitor, and synchronization service at startup.

## Offline & Synchronization

Saving a visit follows this flow:

```text
Save visit
  -> Persist to local Drift database
  -> Mark as pending
  -> Attempt synchronization
  -> Mark as syncing
  -> Submit through Retrofit and Dio
  -> Success: mark as synced
  -> Failure: preserve data and mark as failed
```

Visits remain available locally regardless of synchronization success. The database stores synchronization status, attempt count, last attempt time, and successful synchronization time. Records interrupted while syncing are recovered as pending when the application starts.

Synchronization is triggered when:

- Dependencies initialize and the app starts.
- Connectivity changes back to an available state.
- The app resumes from the background.
- A retry timer reaches the next retry deadline.
- The user manually refreshes or retries synchronization.

Failed records use persisted exponential backoff beginning at two seconds and bounded at 256 seconds. Manual retry bypasses the current delay. Synchronization is single-flight so overlapping triggers do not submit the same work concurrently.

The app currently uses `MockApiAdapter` as an injectable Dio `HttpClientAdapter`. It can simulate successful requests, connection failures, timeouts, and server errors. The visit ID is sent as the idempotency key, and the returned acknowledgement ID is validated before a visit is marked as synced.

## Getting Started

### Prerequisites

- Flutter with a Dart SDK compatible with the constraint in `pubspec.yaml` (`^3.12.0`).
- A configured Flutter platform target such as Android, iOS, desktop, or web.

### Install and run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Generated files are already present in the repository, but code generation should be rerun after changing annotated database, Retrofit, Freezed, or JSON model definitions.

## Testing

Run the automated test suite with:

```bash
flutter test
```

The tests cover successful synchronization, failed synchronization followed by manual retry, automatic retry through the retry timer, deletion of a pending visit, and rendering of the visits home screen.

To manually verify offline behavior:

1. Launch the app and create a visit.
2. Disable Wi-Fi and mobile data, or enable airplane mode.
3. Confirm that the visit remains visible locally with a pending or failed state.
4. Close and reopen the app to verify that the visit persists.
5. Restore connectivity and wait for automatic synchronization, or use the manual retry action.
6. Confirm that the visit changes to the synced state.

For deterministic failure simulation during development, set one of the following flags on `getIt<MockApiAdapter>()` before saving a visit:

```dart
getIt<MockApiAdapter>().failNextRequest = true;
getIt<MockApiAdapter>().timeoutNextRequest = true;
getIt<MockApiAdapter>().serverErrorNextRequest = true;
```

These flags affect the next mock request only.

## App Download & Demo

- **Android APK:** [Download FieldBook via AppSend](https://www.appsend.dev/i/3600f971-f866-43c1-b4c9-fa2a39b1999f)
- **Screen Recording:** [Watch App Demonstration](https://drive.google.com/drive/u/0/folders/1m0yub3V0b5WDJB3E7O1QkhoOpmrdMkf2)

The demonstration showcases visit creation, offline data persistence, automatic synchronization, and retry handling.

## Screenshots

<p align="center">
 <img width="1080" height="2400" alt="Screenshot_2026-12-17-20-55-43-296_com example fieldbook" src="https://github.com/user-attachments/assets/08dcdf54-c7d4-4da6-9a03-ceee4600b030" />
<img width="1080" height="2400" alt="Screenshot_2026-12-17-20-55-24-215_com example fieldbook" src="https://github.com/user-attachments/assets/d3beb86c-89d1-417f-9ae8-f108076d0405" />
<img width="1080" height="2400" alt="Screenshot_2026-12-17-20-55-21-932_com example fieldbook" src="https://github.com/user-attachments/assets/b8ff123d-121c-4ef0-904b-f709cc1db8a5" />
<img width="1080" height="2400" alt="Screenshot_2026-12-17-20-51-52-359_com example fieldbook" src="https://github.com/user-attachments/assets/43301bef-75c3-4366-9b5c-1633102537be" />
<img width="1080" height="2400" alt="Screenshot_2026-12-17-20-51-48-210_com example fieldbook" src="https://github.com/user-attachments/assets/2421ae9f-84f4-473a-acef-43162165a61f" />
</p>


## Future Improvements

A production version should add a real authenticated backend with server-side idempotency, durable background synchronization, upload handling for photo attachments, structured logging and telemetry, and integration tests against the backend contract.
