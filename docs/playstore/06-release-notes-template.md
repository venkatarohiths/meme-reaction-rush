# Release Notes Template

## v1.0.0 (Build 2) - RC2
- Stabilized startup/runtime error handling and fallback rendering.
- Verified quality gates: dependencies resolved, format clean, static analysis clean, tests passing.
- Built production Android artifacts:
  - `build/app/outputs/bundle/release/app-release.aab`
  - `build/app/outputs/flutter-apk/app-release.apk`
- Validated emulator smoke flow:
  - app launch succeeds
  - gameplay round runs to completion
  - settings sheet opens and exposes toggles
  - restart (`Run it back`) returns to active round
- Finalized release governance docs (`RELEASE_CANDIDATE_CHECKLIST.md`, `ROLLBACK.md`).

## Known limitations
- Play Console submission, policy attestations, and staged rollout actions remain owner-only.
- Release key material (`android/key.properties` + keystore) must be provided on owner machine prior to final upload build.
