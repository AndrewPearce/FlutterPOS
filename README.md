# Flutter POS

A Flutter app for Android and iOS with Sales, Returns, and Deliveries menu buttons.

Deliveries opens a date picker defaulting to today and a camera barcode scanner
powered by `mobile_scanner`. A successful scan returns to Deliveries and displays
the last barcode. Sales, Returns, and View Delivery are placeholders.

## Run

```sh
flutter pub get
flutter run
```

Select an Android emulator or connected device. Building and running for iOS requires macOS with Xcode.

After adding the scanner plugin, stop and restart the app with `flutter run`
(hot reload alone does not load native plugins). Allow camera access when prompted.
Test barcode scanning on a physical device with a camera.

## Check

```sh
flutter analyze
flutter test
```
