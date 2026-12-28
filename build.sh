#!/usr/bin/env bash
# Compila 90-Days-Asteroid.apk sin Gradle: aapt2 + javac + d8 + zipalign + apksigner
#
# Requisitos (variables de entorno):
#   JAVA_HOME     JDK 17+
#   ANDROID_BT    carpeta de build-tools (aapt2, d8, zipalign, apksigner)
#   ANDROID_JAR   android.jar de la plataforma (compileSdk 37 / Android 17)
#   KEYSTORE      clave de firma estable (fuera del repo, nunca se sube)
#   KEYSTORE_PASS / KEY_ALIAS / KEY_PASS  datos de la clave
set -euo pipefail
cd "$(dirname "$0")"
: "${JAVA_HOME:?falta JAVA_HOME}"
: "${ANDROID_BT:?falta ANDROID_BT}"
: "${ANDROID_JAR:?falta ANDROID_JAR}"
: "${KEYSTORE:?falta KEYSTORE (clave estable, fuera del repo)}"
export PATH="$JAVA_HOME/bin:$PATH"
OUT="${OUT:-$PWD/90-Days-Asteroid.apk}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

mkdir -p "$WORK/assets" "$WORK/compiled" "$WORK/classes" "$WORK/dex"
cp index.html "$WORK/assets/index.html"

echo "== aapt2 compile/link (minSdk 26, targetSdk 37) =="
"$ANDROID_BT/aapt2" compile --dir res -o "$WORK/compiled/res.zip"
"$ANDROID_BT/aapt2" link -o "$WORK/compiled/unsigned.apk" \
  -I "$ANDROID_JAR" \
  --manifest AndroidManifest.xml \
  -A "$WORK/assets" \
  --min-sdk-version 26 \
  --target-sdk-version 37 \
  "$WORK/compiled/res.zip"

echo "== javac =="
javac -encoding UTF-8 -source 8 -target 8 -cp "$ANDROID_JAR" -d "$WORK/classes" \
  $(find src -name '*.java')

echo "== d8 =="
"$ANDROID_BT/d8" --lib "$ANDROID_JAR" --min-api 26 --output "$WORK/dex" \
  $(find "$WORK/classes" -name '*.class')

echo "== empaquetar dex + zipalign =="
cp "$WORK/compiled/unsigned.apk" "$WORK/compiled/with-dex.apk"
zip -q -j "$WORK/compiled/with-dex.apk" "$WORK/dex/classes.dex"
"$ANDROID_BT/zipalign" -f -p 4 "$WORK/compiled/with-dex.apk" "$WORK/compiled/aligned.apk"

echo "== apksigner (clave estable) =="
"$ANDROID_BT/apksigner" sign \
  --ks "$KEYSTORE" --ks-pass "pass:${KEYSTORE_PASS:-android}" \
  --key-pass "pass:${KEY_PASS:-android}" \
  --ks-key-alias "${KEY_ALIAS:-90days}" \
  --out "$OUT" "$WORK/compiled/aligned.apk"

"$ANDROID_BT/apksigner" verify --verbose "$OUT" | head -5
ls -lh "$OUT"
echo "== listo: $OUT =="
