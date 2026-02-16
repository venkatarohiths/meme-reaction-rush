# Release Checklist

## Preflight
- [ ] `flutter pub get`
- [ ] `flutter analyze` passes
- [ ] `flutter test` passes
- [ ] Version bump in `pubspec.yaml` (`x.y.z+build`)
- [ ] App ID confirmed (`com.rorostudio.memereactionrush` or final)

## Legal + Policy
- [ ] Privacy policy hosted at public URL
- [ ] Data Safety form completed
- [ ] Content rating questionnaire completed
- [ ] Copyright audit of all assets complete

## Store Assets
- [ ] App icon uploaded
- [ ] Feature graphic uploaded
- [ ] 2-8 phone screenshots uploaded
- [ ] Short + full descriptions finalized

## Release Build
- [ ] Release signing configured
- [ ] `flutter build appbundle --release`
- [ ] Upload AAB to Play Console
- [ ] Create release notes
- [ ] Rollout staged (recommended)
