# Until Next

Until Next is an offline shared diary for Android and iOS. Pages are sealed on
the phone and are intended to open only after circle members meet over
Bluetooth. The app has no server, account, analytics, advertising or in-app
network access.

## Requirements

- Flutter 3.41+ (Dart 3.11+)
- Android SDK and Android 10+ device for Android builds
- macOS with Xcode and CocoaPods for iOS builds
- Rust toolchain for the audited Shamir bridge

## Build and verify

```sh
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

On macOS, build an iOS archive ready for signing with:

```sh
flutter build ios --release --no-codesign
```

Accept Android SDK licenses on the build machine with
`flutter doctor --android-licenses`. Install and sign release builds using the
platform's standard Android Studio or Xcode workflow. Never commit signing
credentials.

The mixed-platform Bluetooth spike and real-device acceptance tests must be
run on at least three physical phones, including Android and iPhone. Emulator
or simulator results do not prove BLE interoperability. See
[`docs/STATUS.md`](docs/STATUS.md) and [`docs/TEST_REPORT.md`](docs/TEST_REPORT.md)
for current progress and evidence.
