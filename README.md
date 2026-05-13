# Doctor Appointment App

Flutter client for booking and managing medical appointments. Patients can browse specialties and doctors, book visits, manage addresses and payments at checkout, and review their upcoming appointments. The project is structured for a clean architecture style (feature modules, BLoC, and dependency injection).

---

## Screenshots

### Mobile app

| Home | Doctors |
| :---: | :---: |
| ![Home](screenshots/app-home.png) | ![Doctors](screenshots/app-doctors.png) |

| Booking | Confirmed |
| :---: | :---: |
| ![Booking](screenshots/app-booking.png) | ![Confirmed](screenshots/app-confirmed.png) |

| Appointments |
| :---: |
| ![Appointments](screenshots/app-appointments.png) |

### Admin web dashboard

| Dashboard | Appointments |
| :---: | :---: |
| ![Admin dashboard](screenshots/admin-dashboard.png) | ![Admin appointments](screenshots/admin-appointments.png) |

| Specialities |
| :---: |
| ![Admin specialities](screenshots/admin-specialities.png) |

---

## Features

- **Authentication** — Sign in / sign up with session handling and secure storage.
- **Home** — Dashboard with specialties and quick access to care options.
- **Doctors** — Browse providers and availability.
- **Booking** — Book an appointment slot and see confirmation flow.
- **My appointments** — List and track patient appointments.
- **Profile** — View and edit profile and security settings.
- **Checkout** — Addresses, orders, and payment integration (e.g. Razorpay) where configured against your backend.

---

## Tech stack

| Area | Choice |
|------|--------|
| **UI** | Flutter (Material 3–style theming) |
| **State** | `flutter_bloc` |
| **Navigation** | `go_router` |
| **Networking** | `dio` (+ auth interceptor) |
| **DI** | `get_it` |
| **Functional helpers** | `fpdart` |
| **Config** | `flutter_dotenv` (bundled `assets/env/default.env`) |
| **Storage** | `flutter_secure_storage`, `shared_preferences` |
| **Testing** | `bloc_test`, `mocktail`, `integration_test` |

---

## Requirements

- Flutter SDK compatible with **Dart ^3.10.1** (see `pubspec.yaml`).
- iOS: Xcode and CocoaPods for device builds.
- Android: Android Studio / SDK as usual for Flutter.

---

## Getting started

```bash
flutter pub get
```

Run on a device or simulator:

```bash
flutter run
```

iOS (after `pod install` in `ios/` if needed):

```bash
cd ios && pod install && cd ..
flutter run
```

---

## Local environment setup

`.env` in the project root is optional and is **not** read by the app on iOS/Android ([flutter_dotenv](https://pub.dev/packages/flutter_dotenv) loads from bundled assets only).

Committed defaults live in **`assets/env/default.env`** (same keys as `.env.example`). Edit that file for build-time defaults, or duplicate it into `.env.example` / root `.env` for documentation and local tooling only.

1. Copy the template (optional, for your own reference only):
   - `cp .env.example .env`
2. For the **running Flutter app** (simulator/device), set values in **`assets/env/default.env`** (this file is bundled; the app does not read root `.env`).
3. Keep **`.env.example`** in sync with `assets/env/default.env` when you change defaults.

Typical keys:

- `ENABLE_LOGGING` (`true` or `false`)
- `APP_ENV` (for example: `development`, `staging`, `production`)
- `API_BASE_URL` (your API base URL, for example `https://api.example.com`)

`.env` is intentionally gitignored and must not be committed.

---

## Notes for public repositories

- Never commit `.env`, private keys, tokens, or service-account credentials.
- Screenshots under `screenshots/` illustrate the product; replace or extend them when the UI changes.
