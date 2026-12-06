#!/usr/bin/env bash
# Create the Android upload keystore and print the four GitHub secrets that release-android.yml needs.
# Run anywhere with a JDK (keytool).  Output goes to the directory given as $1 (default: ./keystore-out),
# which must NOT be inside the repository.  Keep the .jks and the passwords safe: Google Play App Signing
# lets you reset a lost upload key, but it costs a support ticket.
#
#   bash tools/make_android_keystore.sh /path/outside/repo
set -euo pipefail
OUT="${1:-./keystore-out}"
mkdir -p "$OUT"
ALIAS="upload"
STORE_PASS="$(openssl rand -base64 24 | tr -d '/+=' | cut -c1-24)"
KEY_PASS="$STORE_PASS"
keytool -genkeypair -v -storetype JKS \
  -keystore "$OUT/upload-keystore.jks" -alias "$ALIAS" \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass "$STORE_PASS" -keypass "$KEY_PASS" \
  -dname "CN=TravelBuddy Upload, O=TravelBuddy, C=IN" >/dev/null 2>&1
{
  echo "# GitHub repository secrets for release-android.yml  (generated $(date -u +%FT%TZ))"
  echo "ANDROID_KEY_ALIAS=$ALIAS"
  echo "ANDROID_KEYSTORE_PASSWORD=$STORE_PASS"
  echo "ANDROID_KEY_PASSWORD=$KEY_PASS"
  echo "ANDROID_KEYSTORE_BASE64=$(base64 -w0 "$OUT/upload-keystore.jks")"
} > "$OUT/ANDROID_SECRETS.txt"
chmod 600 "$OUT/ANDROID_SECRETS.txt" "$OUT/upload-keystore.jks"
echo "Written: $OUT/upload-keystore.jks and $OUT/ANDROID_SECRETS.txt"
