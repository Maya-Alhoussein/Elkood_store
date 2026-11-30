# ELKOOD Store

A simple e-commerce app built with **Flutter** and **GetX**, powered by the [Fake Store API](https://fakestoreapi.com).

## Features

- **Authentication**: register a new account and log in. The session is saved locally, so the user stays logged in after closing the app.
- **Products**: browse products with images, prices and ratings, search them, filter by category, and open a product's details.
- **Cart**: add, remove and change the quantity of products, save the cart, and view the history of saved carts.
- **Profile**: view the logged-in user's data and log out.
- **Localization**: English and Arabic (RTL) support.
- **Animations**: page transitions, animated lists, Lottie empty states and shimmer loading.

## Tech Stack

| Purpose | Package |
|---|---|
| State management, routing, DI | [get](https://pub.dev/packages/get) |
| Networking | [http](https://pub.dev/packages/http) |
| Local storage | [hive_ce](https://pub.dev/packages/hive_ce) |
| Models / JSON | [freezed](https://pub.dev/packages/freezed), [json_serializable](https://pub.dev/packages/json_serializable) |
| Responsive UI | [flutter_screenutil](https://pub.dev/packages/flutter_screenutil) |
| Images | [cached_network_image](https://pub.dev/packages/cached_network_image) |
| Animations | [flutter_animate](https://pub.dev/packages/flutter_animate), [lottie](https://pub.dev/packages/lottie), [shimmer](https://pub.dev/packages/shimmer) |
| Localization | flutter_localizations, [intl](https://pub.dev/packages/intl) |

## Requirements

| Tool | Version |
|---|---|
| Flutter | **3.47.7** (stable channel) |
| Dart | **3.13.5** |
| Android | Android Studio with an emulator or a physical device |
| iOS (optional) | Xcode with an iOS Simulator (macOS only) |

Check your versions with:

```bash
flutter --version
```

## Getting Started

```bash
# 1. Clone the repository
git clone https://github.com/Maya-Alhoussein/Elkood_store.git
cd Elkood_store

# 2. Install dependencies
flutter pub get

# 3. Check available devices / emulators
flutter devices
flutter emulators
flutter emulators --launch <emulator_id>

# 4. Run the app
flutter run
```

## Demo Account

Use the **"Use demo account"** button on the login screen, or enter:

| Username | Password |
|---|---|
| `mor_2314` | `83r5^_` |

> **Note:** fakestoreapi.com does not persist newly registered users, so accounts created from the register screen are also stored locally (password hashed) to allow logging in with them later on the same device.

## Useful Commands

| Command | Description |
|---|---|
| `flutter pub get` | Install dependencies |
| `flutter run` | Run the app in debug mode |
| `flutter run -d <device_id>` | Run on a specific device |
| `flutter run --release` | Run in release mode |
| `dart run build_runner build --delete-conflicting-outputs` | Regenerate `freezed` / `json_serializable` files after editing models |
| `flutter gen-l10n` | Regenerate localization files after editing `.arb` files |
| `flutter analyze` | Run static analysis |
| `flutter test` | Run unit tests |
| `flutter build apk --release` | Build a release APK (`build/app/outputs/flutter-apk/app-release.apk`) |
| `flutter clean` | Clean build artifacts |

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── common_imports.dart       # Shared imports
├── app/
│   ├── initial_binding.dart  # Global dependencies (API client, repositories, services)
│   ├── routes/               # App routes and pages (GetX navigation)
│   └── theme/                # Colors and theme
├── core/
│   ├── localization/         # Language service and l10n helpers
│   ├── network/              # HTTP client, endpoints, API exceptions
│   ├── services/             # AuthService (logged-in user state)
│   ├── storage/              # Hive initialization and local storage helpers
│   └── utils/                # Validators, formatters, snackbars, load status
├── data/
│   ├── models/               # Product, User, CartItem, SavedCart (freezed)
│   └── repositories/         # Auth, Product and Cart repositories
├── features/
│   ├── splash/
│   ├── auth/                 # Login & register (bindings, controllers, views, widgets)
│   ├── home/                 # Bottom navigation
│   ├── products/             # Product list, search, categories, details
│   ├── cart/                 # Cart and saved carts
│   └── profile/              # User profile
├── shared/widgets/           # Reusable widgets
└── l10n/                     # English & Arabic translations
```

### Architecture

The app follows a **feature-based layered architecture**:

- **Presentation** (`features/`): screens (`views`) observe reactive state in **GetX controllers**, and each feature registers its dependencies through **bindings**.
- **Data** (`data/`): **repositories** combine the remote API (`ApiClient`) with local storage (`Hive`) and expose typed models to controllers.
- **Core** (`core/`): cross-cutting infrastructure such as networking, storage, services, localization and utilities.

## API

All data comes from [fakestoreapi.com](https://fakestoreapi.com):

| Endpoint | Usage |
|---|---|
| `POST /auth/login` | Login |
| `POST /users`, `GET /users/{id}` | Register, user profile |
| `GET /products`, `GET /products/{id}` | Products list and details |
| `GET /products/categories` | Categories |
| `POST /carts`, `GET /carts/user/{id}` | Save cart, saved carts |
