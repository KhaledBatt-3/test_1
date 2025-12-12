---
description: Build an Android APK for testing on a physical device
---

# Build APK for Android

This workflow builds a "fat" APK (containing binaries for all architectures) or a specific split APK that you can install on your Android device.

## 1. Build the APK

Run the following command to build a release APK. This may take a few minutes.

```bash
flutter build apk --release
```

// turbo
## 2. Locate the APK

Once the build is complete, the APK will be located at:
`build/app/outputs/flutter-apk/app-release.apk`

## 3. Install on Device

You can transfer this file to your phone via USB, Google Drive, or email.
Alternatively, if your phone is connected via USB with Developer Mode enabled:

```bash
flutter install
```
