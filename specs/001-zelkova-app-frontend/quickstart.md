# Quickstart: Zelkova App Frontend

## Setup

1.  **Install Flutter**: Make sure you have Flutter >=3.10.0 installed.
2.  **Clone the repository**: `git clone ...`
3.  **Install dependencies**: `flutter pub get`

## `pubspec.yaml`

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State management
  provider: ^6.0.0

  # Networking
  http: ^0.13.0
  cached_network_image: ^3.0.0

  # UI
  flutter_naver_map: ^1.0.0
  flutter_rating_bar: ^4.0.0
  intl: ^0.18.0

  # Storage
  flutter_secure_storage: ^8.0.0
  hive: ^2.0.0
  hive_flutter: ^1.0.0

  # Firebase
  firebase_core: ^4.2.0
  firebase_auth: ^6.1.1
  google_sign_in: ^7.2.0

dev_dependencies:
  flutter_test:
    sdk: flutter

  # Code generation
  hive_generator: ^1.0.0
  build_runner: ^2.0.0
```

## Firebase Setup

-   **Android**: Add the `google-services.json` file to `android/app/`.
-   **iOS**: Add the `GoogleService-Info.plist` file to `ios/Runner/`.

## Android Configuration

-   Add your Naver Maps API key to `android/app/src/main/AndroidManifest.xml`.

## iOS Configuration

-   Add your Naver Maps API key to `ios/Runner/Info.plist`.

## Running the App

-   `flutter run`
