# apk/

Release APKs and App Bundles for **Waveguard** are copied here after a local Flutter build.
Generated artifacts — do not edit by hand (and avoid committing large `.apk`/`.aab` binaries to Git).

## Build Waveguard Release APK

```powershell
cd ..\Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
Copy-Item .\build\app\outputs\flutter-apk\app-release.apk ..\apk\waveguard-1.0.0.apk
```

## Build Play Store App Bundle (AAB)

```powershell
cd ..\Source-Code
flutter build appbundle --release
Copy-Item .\build\app\outputs\bundle\release\app-release.aab ..\apk\waveguard-1.0.0.aab
```

## Install on an Android Device

```powershell
adb install -r ..\apk\waveguard-1.0.0.apk
```

Or run directly from `Source-Code/`:

```powershell
flutter install
```

> Release builds currently use the Flutter debug signing config. Configure a production
> keystore in `Source-Code/android/key.properties` before publishing to Google Play.
