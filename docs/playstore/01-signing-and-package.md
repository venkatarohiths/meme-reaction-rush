# Android Signing + Package Setup (Production)

## Package ID (must stay constant after first release)
- Final package/application ID: `com.rorostudio.memereactionrush`
- Verified in:
  - `android/app/build.gradle.kts` (`namespace`, `applicationId`)
  - `android/app/src/main/kotlin/com/rorostudio/memereactionrush/MainActivity.kt`

## 1) Generate upload keystore (owner machine)
```bash
cd /Users/roroagent/.openclaw/workspace/meme_reaction_rush
./scripts/generate_keystore.sh "$HOME/upload-keystore.jks" upload "<STORE_PASSWORD>" "<KEY_PASSWORD>"
```

## 2) Create local signing properties (never commit)
```bash
cd /Users/roroagent/.openclaw/workspace/meme_reaction_rush
./scripts/setup_key_properties.sh "$HOME/upload-keystore.jks" upload "<STORE_PASSWORD>" "<KEY_PASSWORD>" android
```

This writes `android/key.properties` with:
```properties
storePassword=...
keyPassword=...
keyAlias=upload
storeFile=/absolute/path/to/upload-keystore.jks
```

## 3) Verify release signing wiring
`android/app/build.gradle.kts` loads `key.properties` when present and uses release signing config.

- If `android/key.properties` exists -> signed with release key.
- If missing -> falls back to debug signing (local-only fallback).

## 4) Build release bundle
```bash
cd /Users/roroagent/.openclaw/workspace/meme_reaction_rush
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter build appbundle --release
```

Output:
- `build/app/outputs/bundle/release/app-release.aab`

## 5) Play App Signing notes (owner-only in Console)
- Upload `app-release.aab` to an internal track first.
- Keep the upload keystore backed up securely (password manager + encrypted backup).
- Do not rotate key unless necessary.
