# Robustness Pass (RC1)

## 1) Core complexity notes

### Question selection (`_nextQuestion`)
- Operation: choose random question from list.
- Time: **O(1)** for index generation + direct access.
- Space: **O(1)**.

### Scoring update (`answer`)
- Operation: compare selected index, update streak/score, trigger haptics/sfx, next question.
- Time: **O(1)** deterministic arithmetic + one random selection.
- Space: **O(1)**.

### Timer loop (`_startTimer` periodic callback)
- Operation each tick: decrement seconds, finish when boundary is reached.
- Time per tick: **O(1)**.
- Space: **O(1)**.
- Total over full round: **O(T)** where T = round duration in seconds (20 by default).

### Persistence (`SharedPreferences` read/write)
- Logical complexity: **O(1)** key-value operations (SDK-backed I/O).
- Space: **O(1)** per key.

## 2) Corner case coverage

Implemented/handled:
1. Timer boundary at 0s: clamps to 0, finishes once, persists high score.
2. Rapid taps/double taps: answer lock prevents overlapping answer processing.
3. Empty prompt set: fallback prompt/choice shown instead of crash.
4. Persistence corruption/failure: repository catches exceptions and falls back safely.
5. Toggle state persistence: sound/haptics persisted and reloaded at init.
6. Reset best score flow: implemented in settings and tested.
7. App background/foreground timer behavior: lifecycle pause/resume integrated.
8. Orientation/layout constraints: safe-area + scrollable layout for small heights.
9. Low-memory restart behavior (testable subset): state restored from persisted settings/high score after controller re-init.

## 3) Automated tests added
See `test/game_controller_test.dart` and updated widget smoke test.

## 4) Test matrix summary
See `docs/TEST_MATRIX.md`.
