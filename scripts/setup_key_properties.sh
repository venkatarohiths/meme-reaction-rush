#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 5 ]]; then
  echo "Usage: $0 <store-file-abs-path> <alias> <store-password> <key-password> <android-dir>"
  exit 1
fi

STORE_FILE="$1"
KEY_ALIAS="$2"
STORE_PASSWORD="$3"
KEY_PASSWORD="$4"
ANDROID_DIR="$5"

cat > "$ANDROID_DIR/key.properties" <<EOF
storePassword=$STORE_PASSWORD
keyPassword=$KEY_PASSWORD
keyAlias=$KEY_ALIAS
storeFile=$STORE_FILE
EOF

echo "Wrote $ANDROID_DIR/key.properties"
