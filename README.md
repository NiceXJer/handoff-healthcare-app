# FHIR Shift-Handoff Companion (synthetic data only, not for clinical use)

## Setup
```
flutter create --project-name handoff .
flutter pub add flutter_bloc dio get_it drift drift_flutter
flutter pub add dev:drift_dev dev:build_runner
```
In pubspec.yaml, under `flutter:`, add:
```
  assets:
    - assets/fhir/
```
Then:
```
rm test/widget_test.dart
dart run build_runner build
flutter test
flutter run            # add --dart-define=PROXY_URL=... for AI
```

## Status
Done: FHIR R4 Bundle import, Drift cache, note editor, rule checks, review, sign-off.
Not yet: AI proxy server, sync to a FHIR server, real login.
