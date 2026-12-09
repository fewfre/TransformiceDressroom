# Android build (AIR)

Packages the existing ActionScript sources as an Android APK with the [Harman AIR SDK](https://airsdk.dev) (tested with 51.5.1).
The desktop/web sources in `src/` are **not modified**: `mobile/build.sh` puts `mobile/src` ahead of `src` on the source path, so
`mobile/src/ext/ParentAppSystem.as` shadows the stub in `src/ext/` (the same hook the original wrapper apps use).

## Build

    AIR_SDK=/path/to/AIRSDK ./mobile/build.sh [debug|release]
    # optional: ARCH=armv8|armv7|x86|x64|all  (x64 for the Android emulator), ANDROID_SDK=~/Android/Sdk
    adb install -r mobile/build/TransformiceDressroom.apk

Needs the AIR SDK (install via the [AIR SDK Manager](https://airsdk.dev/download/airsdkmanager/)), Java, and the Android SDK
(`platform-tools`). A throwaway debug keystore is generated at `mobile/dressroom-debug.p12` (git-ignored); use your own for releases.

## Status

Verified on an Android 14 x86_64 emulator: app loads (bundled `resources/`), items can be selected, lists scroll by touch-drag,
and "save image" writes to the gallery (requests the runtime permission first via `mobile/src/MobileCameraRoll.as`).

Known limitations / not yet verified on device:
- Gallery images are saved by Android's CameraRoll API as **JPEG** (no transparency).
- `FileReference.save/browse` (outfit CSV export/import, GIF download, color-finder image picker) are not supported by AIR mobile
  and have not been ported; they will show an error.
- Drag-scrolling a list also selects the item under the finger.
- Online features (share-code pastebin, GIF conversion) depend on the upstream servers.
