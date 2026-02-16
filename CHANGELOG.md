# Changelog

All notable changes to this project are documented in this file.

## [1.0.0-rc2] - 2026-02-16
### Added
- Release-candidate governance docs: `RELEASE_CANDIDATE_CHECKLIST.md` and `ROLLBACK.md`.
- Scriptable Android emulator smoke validation for startup, gameplay flow, settings, and restart.

### Changed
- Hardened global error and runtime fallback wiring in app bootstrap (`main.dart`) and gameplay surface.
- Updated Play Store docs for RC2 and release-day runbook alignment.
- Expanded `.gitignore` to exclude local Android SDK/build secrets (`android/local.properties`) and env files (`.env*`).

### Verified
- Quality gates pass: format, analyze, tests.
- Release artifacts produced: signed-compatible `app-release.aab` and `app-release.apk`.

## [1.0.0-rc1] - 2026-02-16
### Added
- First Android release-candidate build pipeline and Play Store documentation skeleton.
- Gameplay settings persistence, SFX integration, and core robustness test coverage.
