# RELEASE_CANDIDATE_CHECKLIST.md

Use this as a strict **GO / NO-GO** gate before Play Store submission.

## 1) Repository hygiene (GO required)
- [ ] Working tree clean (`git status --porcelain` returns nothing)
- [ ] On release branch (`release/v1.0.0-rc2`)
- [ ] `.gitignore` blocks secrets/artifacts (`android/key.properties`, `android/local.properties`, `*.jks`, `*.keystore`, `.env*`, `build/`)
- [ ] Changelog updated for RC2 (`CHANGELOG.md`)

**NO-GO if any unchecked.**

## 2) Quality gates (GO required)
Run and require success:
- [ ] `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter pub get`
- [ ] `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/dart format --set-exit-if-changed .`
- [ ] `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter analyze`
- [ ] `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter test`

**NO-GO on any failure.**

## 3) Android release build (GO required)
- [ ] `flutter build appbundle --release` succeeds
- [ ] `flutter build apk --release` succeeds
- [ ] AAB present: `build/app/outputs/bundle/release/app-release.aab`
- [ ] APK present: `build/app/outputs/flutter-apk/app-release.apk`

**NO-GO if artifact missing or build failed.**

## 4) Production config audit (GO required)
- [ ] Package id consistent: `com.rorostudio.memereactionrush`
- [ ] Version aligned: `pubspec.yaml` = `1.0.0+2`; Gradle resolves to `versionName=1.0.0`, `versionCode=2`
- [ ] Release signing wiring validated (`android/app/build.gradle.kts` reads `android/key.properties`)
- [ ] SDK baselines acceptable for modern Play deployment (minSdk 21+, targetSdk via Flutter stable current API)

**NO-GO if package/version/signing mismatch.**

## 5) Runtime smoke checks (GO required)
- [ ] App launches on Android emulator/device without crash
- [ ] Round plays and reaches end state
- [ ] Settings opens and closes cleanly
- [ ] Restart action (`Run it back`) returns to active gameplay

**NO-GO on crash/startup failure or broken core flow.**

## 6) Store readiness (owner + docs)
- [ ] Listing fields complete (`docs/playstore/02-store-listing-checklist.md`)
- [ ] Data Safety + Content Rating answers reviewed (`docs/playstore/03-content-rating-and-data-safety.md`)
- [ ] Privacy policy hosted publicly over HTTPS
- [ ] Release notes prepared (`docs/playstore/06-release-notes-template.md`)

**NO-GO if required Play Console fields are incomplete.**

---

## Final decision
- **GO** only if every section above is fully checked.
- Otherwise **NO-GO** and log blockers with owners + ETA.
