#!/bin/sh
# Build sora-editor (editor + language-textmate) from source into a DEX folder.
# Usage: ./build-sora-dex.sh [sora-source-dir] [out-dir]
set -eu

ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="${1:-$ROOT/sora-editor-0.23.7}"
OUT="${2:-$ROOT/out}"

if [ ! -d "$SRC" ]; then
  echo "Folder source tidak ada: $SRC" >&2
  echo "Ekstrak dulu sora-editor-0.23.7-source.zip di folder ini." >&2
  exit 1
fi
: "${JAVA_HOME:?Set JAVA_HOME ke JDK 17}"
: "${ANDROID_HOME:?Set ANDROID_HOME ke Android SDK (platform 36, build-tools 35.0.0)}"

BT="$ANDROID_HOME/build-tools/35.0.0"
LIB="$ANDROID_HOME/platforms/android-36/android.jar"
if [ ! -x "$BT/d8" ] || [ ! -f "$LIB" ]; then
  echo "Butuh build-tools 35.0.0 dan platform android-36 di $ANDROID_HOME" >&2
  exit 1
fi

export PATH="$JAVA_HOME/bin:$PATH"

echo "[1/4] Build AAR Sora dari source..."
(cd "$SRC" && ./gradlew --no-daemon :editor:assembleRelease :language-textmate:assembleRelease)

echo "[2/4] Ambil classes.jar..."
rm -rf "$OUT/aar" "$OUT/sora-dex"
mkdir -p "$OUT/aar/editor" "$OUT/aar/language-textmate" "$OUT/sora-dex"
unzip -q -o "$SRC/editor/build/outputs/aar/editor-release.aar" classes.jar -d "$OUT/aar/editor"
unzip -q -o "$SRC/language-textmate/build/outputs/aar/language-textmate-release.aar" classes.jar -d "$OUT/aar/language-textmate"

echo "[3/4] Ubah ke DEX..."
"$BT/d8" --release --min-api 26 --lib "$LIB" --output "$OUT/sora-dex" \
  "$OUT/aar/editor/classes.jar" "$OUT/aar/language-textmate/classes.jar"

echo "[4/4] Selesai. Hasil DEX:"
ls -la "$OUT/sora-dex"
