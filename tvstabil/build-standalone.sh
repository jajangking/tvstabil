#!/bin/sh
# Build APK standalone TV Stabil (1.5.2-patched + ExoPlayer + minter in-app).
# Butuh: apktool, javac 21, d8 & android.jar (Android SDK), apksigner, keystore.
# Jar dependensi (Media3/Guava/Kotlin) diunduh sekali ke /tmp/opencode/media3.
# Keystore: tvstabil/tvstabil-debug.keystore (TIDAK ada di git — buat sendiri:
#   keytool -genkeypair -keystore tvstabil-debug.keystore -alias tvstabil \
#     -keyalg RSA -keysize 2048 -validity 10000 -storepass android \
#     -keypass android -dname "CN=Android Debug,O=TVStabil,C=ID")
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
AJ=${ANDROID_JAR:-/data/data/com.termux/files/home/android-sdk/platforms/android-36/android.jar}
WORK=/tmp/opencode/fakeplayer
MEDIA=/tmp/opencode/media3
mkdir -p "$MEDIA/jars" "$MEDIA/jars2" "$WORK/classes" "$WORK/dexout"

dl() { # url dest
  [ -s "$2" ] || curl -sL -m 120 -o "$2" "$1"
}
if [ ! -s "$MEDIA/jars/media3-exoplayer-1.5.1.jar" ]; then
  V=1.5.1
  mkdir -p "$MEDIA/aars"
  for a in media3-exoplayer media3-exoplayer-hls media3-common media3-container media3-database media3-decoder media3-extractor media3-datasource; do
    dl "https://maven.google.com/androidx/media3/$a/$V/$a-$V.aar" "$MEDIA/aars/$a-$V.aar"
    unzip -p "$MEDIA/aars/$a-$V.aar" classes.jar > "$MEDIA/jars/$a-$V.jar"
  done
  dl "https://maven.google.com/androidx/annotation/annotation/1.9.1/annotation-1.9.1.jar" "$MEDIA/jars/annotation-1.9.1.jar"
  dl "https://maven.google.com/androidx/collection/collection-jvm/1.4.0/collection-jvm-1.4.0.jar" "$MEDIA/jars2/collection-jvm.jar"
fi
dl "https://maven-central.storage-download.googleapis.com/maven2/com/google/guava/guava/33.3.1-android/guava-33.3.1-android.jar" "$MEDIA/jars2/guava.jar"
dl "https://maven-central.storage-download.googleapis.com/maven2/com/google/guava/failureaccess/1.0.2/failureaccess-1.0.2.jar" "$MEDIA/jars2/failureaccess.jar"
dl "https://maven-central.storage-download.googleapis.com/maven2/com/google/guava/listenablefuture/9999.0-empty-to-avoid-conflict-with-guava/listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar" "$MEDIA/jars2/listenablefuture.jar"
dl "https://maven-central.storage-download.googleapis.com/maven2/org/jspecify/jspecify/1.0.0/jspecify-1.0.0.jar" "$MEDIA/jars2/jspecify.jar"
dl "https://maven-central.storage-download.googleapis.com/maven2/com/google/errorprone/error_prone_annotations/2.27.0/error_prone_annotations-2.27.0.jar" "$MEDIA/jars2/error_prone_annotations.jar"
dl "https://maven-central.storage-download.googleapis.com/maven2/org/checkerframework/checker-qual/3.42.0/checker-qual-3.42.0.jar" "$MEDIA/jars2/checker-qual.jar"
dl "https://maven-central.storage-download.googleapis.com/maven2/org/jetbrains/kotlin/kotlin-stdlib/2.0.21/kotlin-stdlib-2.0.21.jar" "$MEDIA/jars2/kotlin-stdlib.jar"
dl "https://maven-central.storage-download.googleapis.com/maven2/org/jetbrains/annotations/13.0/annotations-13.0.jar" "$MEDIA/jars2/jetbrains-annotations.jar"

CP=$(ls "$MEDIA"/jars/*.jar "$MEDIA"/jars2/*.jar | tr '\n' ':')
rm -rf "$WORK/classes/tvstabil"
javac -source 8 -target 8 -bootclasspath "$AJ" -cp "$CP" \
  -d "$WORK/classes" "$ROOT"/tvstabil/fakeplayer-src/tvstabil/*.java
jar cf "$WORK/ourclasses.jar" -C "$WORK/classes" .

rm -f "$WORK"/dexout/*.dex
d8 --lib "$AJ" --min-api 24 --output "$WORK/dexout" \
  $(ls "$MEDIA"/jars/*.jar "$MEDIA"/jars2/*.jar) "$WORK/ourclasses.jar"
cp "$WORK/dexout/classes.dex" "$WORK/classes2.dex"

apktool b "$ROOT/tvstabil/apktool" -o "$WORK/unsigned.apk"
python3 - "$WORK/unsigned.apk" "$WORK/classes2.dex" << 'PY'
import sys, zipfile
src, dex = sys.argv[1], sys.argv[2]
dst = src.replace("unsigned.apk", "unsigned-final.apk")
with zipfile.ZipFile(src) as zin, zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zout:
    for item in zin.infolist():
        if item.filename == "classes2.dex":
            continue
        zout.writestr(item, zin.read(item.filename))
    zout.write(dex, "classes2.dex")
print("built", dst)
PY

apksigner sign --ks "$ROOT/tvstabil/tvstabil-debug.keystore" \
  --ks-pass pass:android --key-pass pass:android \
  --out "$ROOT/tvstabil/build/tvstabil-1.5.2-standalone.apk" \
  "$WORK/unsigned-final.apk"
echo "OK: $ROOT/tvstabil/build/tvstabil-1.5.2-standalone.apk"
echo "Pasang: adb install -r tvstabil/build/tvstabil-1.5.2-standalone.apk"
echo "Playlist standalone-final: tvstabil/nasional-v6.m3u (vidio:NNN + poclive URL apa adanya)"
