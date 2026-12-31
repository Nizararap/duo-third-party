#!/bin/sh
# Relink DUO base APK with a freshly built Sora DEX, then align and sign.
# Usage: ./relink.sh [base-apk] [dex-dir] [output-apk]
set -eu

ROOT="$(cd "$(dirname "$0")" && pwd)"
BASE="${1:-$ROOT/duo-1.0-relink-base.apk}"
DEXDIR="${2:-$ROOT/out/sora-dex}"
OUT="${3:-$ROOT/Duo-1.0-relink.apk}"

if [ ! -f "$BASE" ]; then
  echo "Base APK tidak ada: $BASE" >&2
  exit 1
fi
if ! ls "$DEXDIR"/classes*.dex >/dev/null 2>&1; then
  echo "DEX Sora tidak ada di $DEXDIR. Jalankan build-sora-dex.sh dulu." >&2
  exit 1
fi
: "${JAVA_HOME:?Set JAVA_HOME ke JDK 17}"
: "${ANDROID_HOME:?Set ANDROID_HOME ke Android SDK (platform 36, build-tools 35.0.0)}"

BT="$ANDROID_HOME/build-tools/35.0.0"
if [ ! -x "$BT/zipalign" ] || [ ! -x "$BT/apksigner" ]; then
  echo "Butuh build-tools 35.0.0 di $ANDROID_HOME" >&2
  exit 1
fi
export PATH="$JAVA_HOME/bin:$PATH"

WORK="$ROOT/out"
mkdir -p "$WORK"

echo "[1/4] Gabung DEX Sora ke base APK..."
python3 - "$BASE" "$DEXDIR" "$WORK/unsigned.apk" <<'PY'
import glob, os, re, sys, zipfile
base, dexdir, outpath = sys.argv[1:4]
src = zipfile.ZipFile(base)
names = src.namelist()
nums = []
for n in names:
    m = re.fullmatch(r'classes(\d*)\.dex', n)
    if m:
        nums.append(int(m.group(1) or '1'))
next_num = max(nums, default=1) + 1
dex_files = sorted(glob.glob(os.path.join(dexdir, 'classes*.dex')),
                   key=lambda p: (int(re.search(r'classes(\d*)\.dex$', p).group(1) or '1')))
with zipfile.ZipFile(outpath, 'w') as out:
    for item in src.infolist():
        data = src.read(item.filename)
        zi = zipfile.ZipInfo(item.filename, date_time=item.date_time)
        zi.compress_type = item.compress_type
        zi.external_attr = item.external_attr
        out.writestr(zi, data)
    for i, path in enumerate(dex_files):
        data = open(path, 'rb').read()
        zi = zipfile.ZipInfo('classes%d.dex' % (next_num + i), date_time=(2026, 1, 1, 0, 0, 0))
        zi.compress_type = zipfile.ZIP_DEFLATED
        out.writestr(zi, data)
        print('  + classes%d.dex (%d bytes)' % (next_num + i, len(data)))
PY

echo "[2/4] Align..."
"$BT/zipalign" -p -f 4 "$WORK/unsigned.apk" "$WORK/aligned.apk"

echo "[3/4] Tanda tangani APK..."
KS="${RELINK_KEYSTORE:-$ROOT/relink.keystore}"
if [ ! -f "$KS" ]; then
  echo "  Membuat kunci tanda tangan uji: $KS"
  keytool -genkeypair -keystore "$KS" -alias relink -storepass android -keypass android \
    -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=DUO Relink Test" >/dev/null 2>&1
fi
"$BT/apksigner" sign --ks "$KS" --ks-pass pass:android --key-pass pass:android --out "$OUT" "$WORK/aligned.apk"

echo "[4/4] Verifikasi..."
"$BT/apksigner" verify "$OUT"
echo "Selesai: $OUT"
