# Release Notes Template

## v1.0.0 (Build 2) - RC1
- First release candidate for Meme Reaction Rush.
- Added working in-game sound effects (embedded generated tones).
- Added settings sheet with sound/haptics toggles and reset-best-score action.
- Persisted user settings locally across app restarts.
- Added game lifecycle handling (pause/resume timer on app background/foreground).
- Added fallback UI and structured logging for runtime robustness.
- Added Android signing scripts and release build config updates.
- Added production icon generation pipeline + generated launcher icons.
- Expanded automated tests for gameplay edge cases and persistence flows.

## Known limitations
- Final Play Console fields/submission still require owner credentials.
- Release AAB build is blocked on this host until Android SDK is installed/configured.
