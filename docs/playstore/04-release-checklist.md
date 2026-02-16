# Release Checklist (RC1)

## Preflight quality gates
- [ ] `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter pub get`
- [ ] `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/dart format --set-exit-if-changed .`
- [ ] `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter analyze`
- [ ] `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter test`
- [ ] Version in `pubspec.yaml` is correct (`1.0.0+2` for RC1)
- [ ] Package ID remains `com.rorostudio.memereactionrush`

## Legal + policy
- [ ] Host `PRIVACY_POLICY.md` at a public HTTPS URL
- [ ] Fill Data Safety form using `03-content-rating-and-data-safety.md`
- [ ] Complete IARC questionnaire
- [ ] Final copyright audit of prompts/audio/icon/graphics

## Store assets and listing
- [ ] Upload icon (512x512)
- [ ] Upload feature graphic (1024x500)
- [ ] Upload 2-8 screenshots (phone)
- [ ] Paste short/full description from `02-store-listing-checklist.md`
- [ ] Verify contact email + policy URL

## Release signing + bundle
- [ ] Generate/upload keystore (owner machine)
- [ ] Create `android/key.properties` locally
- [ ] Run release build command:
  - `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter build appbundle --release`
- [ ] Confirm output exists: `build/app/outputs/bundle/release/app-release.aab`

## Console rollout (owner-only)
- [ ] Create Internal testing release
- [ ] Upload AAB + release notes
- [ ] Resolve any Play warnings/errors
- [ ] Promote to closed/production with staged rollout (recommended 10% → 50% → 100%)
