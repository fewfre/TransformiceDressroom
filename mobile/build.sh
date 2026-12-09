#!/usr/bin/env bash
# Builds the Android APK. Usage: AIR_SDK=/path/to/AIRSDK ./mobile/build.sh [debug|release]
# Optional: ARCH=armv7|armv8|x86|x64|all (default: SDK default; use x64 for the emulator).
# Optional: ANDROID_SDK (defaults to ~/Android/Sdk; needs platform-tools/adb).
# Requires: Harman AIR SDK (with Android runtime), Java 11+, and (for packaging) the Android SDK platform-tools.
set -euo pipefail

MODE="${1:-debug}"
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
: "${AIR_SDK:?Set AIR_SDK to your Harman AIR SDK folder}"
OUT="$HERE/build"
mkdir -p "$OUT"

# 1) Compile the *same* sources as the desktop/web build, but for AIR mobile.
#    mobile/src is listed first so mobile/src/ext/* shadows the stub classes in src/ext/*.
"$AIR_SDK/bin/amxmlc" +configname=airmobile \
	-source-path="$HERE/src","$ROOT/src" \
	-library-path+="$ROOT/fla/interface.swc" \
	-library-path+="$ROOT/fla/assets.swc" \
	-library-path+="$ROOT/fla/cheese.swc" \
	-warnings=false -output "$OUT/dressroom.swf" \
	"$ROOT/src/app/Main.as"

# 2) Keystore (kept out of git, see mobile/.gitignore)
STORE="$HERE/dressroom-debug.p12"
if [ ! -f "$STORE" ]; then
	"$AIR_SDK/bin/adt" -certificate -cn TransformiceDressroom -validityPeriod 25 2048-RSA "$STORE" password
fi

# 3) Package. `resources/` is bundled so Fewf.swfUrlBase="" resolves to app:/resources/...
TARGET=apk-debug; [ "$MODE" = release ] && TARGET=apk-captive-runtime
"$AIR_SDK/bin/adt" -package -target "$TARGET" ${ARCH:+-arch "$ARCH"} \
	-storetype pkcs12 -keystore "$STORE" -storepass password \
	"$OUT/TransformiceDressroom.apk" "$HERE/application.xml" \
	-platformsdk "${ANDROID_SDK:-$HOME/Android/Sdk}" \
	-C "$OUT" dressroom.swf \
	-C "$ROOT" resources

echo "Built $OUT/TransformiceDressroom.apk"
