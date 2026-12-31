# Workora Release Artifacts (`apk/`)

Release APK and AAB builds for **Workora** (`com.example.workora`, version `1.0.0`) are placed here after building. Generated artifacts — do not edit by hand or commit large binaries to Git.

## Current Artifact Status

| Artifact | Target Path | Status | Size |
|---|---|---|---|
| Release APK | `apk/workora-1.0.0.apk` | Not built (`flutter` not on `PATH` in build shell) | N/A |
| Release AAB | `apk/workora-1.0.0.aab` | Not built (`flutter` not on `PATH` in build shell) | N/A |

## Build Instructions (Windows PowerShell)

Run the helper script from the repository root once `flutter` is on `PATH`:

```powershell
.\setup\build_release.ps1
```

Or build manually from `Source-Code/`:

```powershell
cd Source-Code
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release

Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\workora-1.0.0.apk -Force
Copy-Item build\app\outputs\bundle\release\app-release.aab ..\apk\workora-1.0.0.aab -Force
```

Check actual file sizes:

```powershell
Get-Item ..\apk\workora-1.0.0.apk, ..\apk\workora-1.0.0.aab |
  Select-Object Name, @{Name='SizeMB';Expression={[math]::Round($_.Length / 1MB, 2)}}, Length
```

## Installation Instructions

### Install APK on an Android Device via ADB
1. Enable **Developer Options** and **USB Debugging** on the Android device.
2. Connect the device via USB and verify it appears with `adb devices`.
3. Install the release APK:

```powershell
adb install -r apk\workora-1.0.0.apk
```

### Sideload APK Directly on Android
1. Copy `apk/workora-1.0.0.apk` to your phone (USB, Drive, etc.).
2. Open the file in your device's file manager.
3. Allow **Install unknown apps** when prompted and tap **Install**.

### Upload AAB to Google Play Console
1. Sign in to Google Play Console and open the **Workora** app entry.
2. Go to **Release → Testing** (or **Production**) and create a new release.
3. Upload `apk/workora-1.0.0.aab` (configure a production upload keystore before publishing).

## Signing Note
Release builds currently use the Flutter debug signing configuration. Configure a production keystore in `Source-Code/android/key.properties` before distributing on Google Play.
