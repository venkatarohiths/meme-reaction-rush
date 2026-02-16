# LAUNCH_DAY.md - Play Launch Runbook

## T-24h
1. Pull latest main branch and verify version (`1.0.0+2` or final chosen build).
2. Run full quality gates:
   - `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter pub get`
   - `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/dart format --set-exit-if-changed .`
   - `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter analyze`
   - `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter test`
3. Confirm `android/key.properties` exists locally and is not committed.
4. Build release AAB:
   - `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter build appbundle --release`
5. Upload AAB to Internal testing; smoke test install on at least 1 physical Android device.
6. Final check of Play listing text/screenshots/content rating/data safety.

## T-1h
1. Confirm no new critical bugs in internal testing.
2. Re-check privacy policy URL is live and reachable.
3. Prepare release notes from `docs/playstore/06-release-notes-template.md`.
4. In Play Console, pre-stage production release with staged rollout percentage.

## Launch (T0)
1. Submit/Start production rollout (recommended 10% staged).
2. Record launch timestamp and release version/build.
3. Post launch announcement in your internal channel/log.

## Post-launch monitoring (first 24h)
1. Check Play Console every 2-4h:
   - Crash-free users
   - ANR rate
   - Vitals warnings
   - Review comments
2. If severe issue appears:
   - Halt staged rollout immediately.
   - Triage + patch + increment build number.
3. If stable after 24h:
   - Increase rollout 10% -> 50% -> 100%.
