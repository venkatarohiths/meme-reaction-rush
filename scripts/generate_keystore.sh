#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 4 ]]; then
  echo "Usage: $0 <keystore-path> <alias> <store-password> <key-password>"
  exit 1
fi

KEYSTORE_PATH="$1"
ALIAS="$2"
STORE_PASSWORD="$3"
KEY_PASSWORD="$4"

keytool -genkeypair -v \
  -keystore "$KEYSTORE_PATH" \
  -alias "$ALIAS" \
  -storepass "$STORE_PASSWORD" \
  -keypass "$KEY_PASSWORD" \
  -keyalg RSA -keysize 4096 -validity 10000

echo "Keystore generated at: $KEYSTORE_PATH"
