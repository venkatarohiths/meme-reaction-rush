# Android Signing + Package Setup

## 1) Confirm package name
Current package:
- `com.rorostudio.memereactionrush`

If changing it, update:
- `android/app/build.gradle.kts` (`namespace`, `applicationId`)
- Kotlin package path under `android/app/src/main/kotlin/...`

## 2) Generate upload keystore

```bash
keytool -genkey -v \
  -keystore ~/upload-keystore.jks \
  -alias upload \
  -keyalg RSA -keysize 2048 -validity 10000
```

## 3) Configure `key.properties` (local only, never commit secrets)
Create `android/key.properties`:

```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=upload
storeFile=/Users/you/upload-keystore.jks
```

## 4) Wire signing in Gradle
Update release signing config in `android/app/build.gradle.kts` to load `key.properties` and use release key.

## 5) Build release AAB

```bash
flutter build appbundle --release
```

Upload output:
- `build/app/outputs/bundle/release/app-release.aab`
