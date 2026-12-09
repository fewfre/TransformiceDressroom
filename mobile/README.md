# Android build (AIR)

Packages the existing ActionScript sources as an Android APK with the [Harman AIR SDK](https://airsdk.dev).
The desktop/web sources in `src/` are **not modified**; `mobile/src/ext/ParentAppSystem.as` shadows the stub in
`src/ext/` so PNG export goes through the Android camera roll.

    AIR_SDK=/path/to/AIRSDK ./mobile/build.sh [debug|release]   # -> mobile/build/TransformiceDressroom.apk

Status: **untested scaffold** (not yet compiled or run on a device/emulator).

Known gaps to verify on device: `FileReference.save/browse` (CSV export/import, GIF download, color-finder image
picker) may be unsupported on AIR mobile; there is no mouse wheel, so lists scroll only via the scrollbar thumb.
