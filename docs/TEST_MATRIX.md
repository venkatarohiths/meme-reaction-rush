# Test Matrix (RC1)

| Area | Case | Method | Result | Evidence Command / Note |
|---|---|---|---|---|
| Static quality | Dependencies resolve | CLI | ✅ Pass | `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter pub get` |
| Formatting | No format drift | CLI | ✅ Pass | `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/dart format --set-exit-if-changed .` |
| Lint/analyze | Analyzer clean | CLI | ✅ Pass | `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter analyze` |
| Unit/widget tests | Full `flutter test` suite | CLI | ⚠️ Blocked (host arch tooling) | Fails invoking x64 `impellerc`; see command output in launch report |
| Build release | AAB generation | CLI | ⚠️ Blocked (missing Android SDK) | `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter build appbundle --release` -> "No Android SDK found" |
| Game loop | Timer boundary at 0s | Automated test added | ✅ Implemented test | `test/game_controller_test.dart` (`timer boundary at 0...`) |
| Input robustness | Rapid taps/double taps | Automated test added | ✅ Implemented test | `test/game_controller_test.dart` (`rapid taps only process one...`) |
| Content fallback | Empty prompt set | Automated test added | ✅ Implemented test | `test/game_controller_test.dart` (`empty prompt set falls back...`) |
| Persistence fallback | repository write corruption | Automated test added | ✅ Implemented test | `test/game_controller_test.dart` (`write failures do not crash`) |
| Preferences | sound/haptics toggle persistence | Automated test added | ✅ Implemented test | `test/game_controller_test.dart` (`toggle state persists...`) |
| Score reset | reset best score flow | Automated test added | ✅ Implemented test | `test/game_controller_test.dart` (`reset best score flow...`) |
| Lifecycle | background/foreground timer pause/resume | Automated test added + runtime wiring | ✅ Implemented test | `test/game_controller_test.dart` + `didChangeAppLifecycleState` in `game_page.dart` |
| Layout resilience | small screen constraints | Automated widget test | ✅ Implemented test | `test/widget_test.dart` (`small layout still renders...`) |
| Low-memory restart | state recovery on re-init (testable subset) | Automated test (re-init prefs) | ✅ Implemented test | `test/game_controller_test.dart` re-init checks |

## Blocker commands
1. `flutter test` blocker:
```bash
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter test
```
Error summary:
- "binary was built with the incorrect architecture... install Rosetta"

2. `flutter build appbundle --release` blocker:
```bash
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter build appbundle --release
```
Error summary:
- "No Android SDK found. Try setting ANDROID_HOME"
