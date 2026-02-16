# ROLLBACK.md

Operational rollback/versioning guidance for Android Play releases.

## Immediate incident response (production issue)
1. **Halt staged rollout** in Play Console immediately.
2. Classify severity:
   - **P0**: crash on startup / data loss / app unusable
   - **P1**: severe feature break with workaround
3. Capture evidence:
   - Play Vitals crash clusters
   - affected versionCode/versionName
   - reproduction steps + device/API

## Rollback options

### Option A: Stop rollout (preferred if not 100% deployed)
- Keep current production version for unaffected users.
- Pause/halt rollout in Play Console.
- Ship a fixed higher build after validation.

### Option B: Publish hotfix build
- Keep `versionName` as patch label (e.g., `1.0.1`) and **increment versionCode**.
- Example in `pubspec.yaml`:
  - from `1.0.0+2`
  - to `1.0.1+3`
- Re-run full quality + smoke + release build, then submit expedited rollout.

### Option C: Full replacement after 100% rollout
- You cannot publish a lower versionCode.
- Build and release a fixed version with a strictly higher versionCode.

## Required version bump rules
- `versionCode` must always increase for each upload.
- `versionName` should communicate semantic intent:
  - RC -> stable: `1.0.0`
  - hotfix: `1.0.1`, `1.0.2`, etc.

## Hotfix command set
```bash
cd /Users/roroagent/.openclaw/workspace/meme_reaction_rush

# 1) Update version in pubspec.yaml (manual edit)
#    e.g. version: 1.0.1+3

# 2) Validate
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter pub get
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/dart format --set-exit-if-changed .
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter analyze
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter test

# 3) Build release artifacts
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter build appbundle --release
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter build apk --release
```

## Verification before re-release
- Confirm fixed issue on emulator + at least one physical device.
- Review Play pre-launch report warnings.
- Update release notes to explicitly mention the fix.

## Post-rollback communication checklist
- Record incident timeline and impacted versions.
- Announce mitigation status internally.
- Add root-cause and prevention follow-up task.
