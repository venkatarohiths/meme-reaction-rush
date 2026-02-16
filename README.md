# Meme Reaction Rush

Android-first Flutter MVP: a 20-second meme reaction game where players pick the funniest/most fitting reaction fast to stack score + streak.

## Features

- 20-second timed rounds
- Meme prompt + 3 reaction choices each turn
- Score + streak combo multiplier
- End screen with restart
- Best score persisted locally (`shared_preferences`)
- Bright meme-style UI with subtle transitions
- Haptics toggle + sound toggle placeholder (ready for future SFX integration)
- Copyright-safe placeholders and explicit asset TODOs

## Tech Structure

```text
lib/
  app.dart
  core/theme/app_theme.dart
  features/game/
    data/
      local_score_repository.dart
      question_bank.dart
    domain/
      meme_question.dart
    presentation/
      game_controller.dart
      game_page.dart
```

## Setup

> This repo can use local Flutter SDK at `../flutter-sdk` if global Flutter is not installed.

```bash
# from project root
export PATH="/Users/roroagent/.openclaw/workspace/.shimbin:$PATH"   # only needed in restricted shells
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter pub get
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter run -d android
```

## Quality Checks

```bash
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter analyze
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter test
```

## Release Build (AAB)

```bash
/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter build appbundle --release
```

Output:
- `build/app/outputs/bundle/release/app-release.aab`

## Android App ID

- Package ID: `com.rorostudio.memereactionrush`

Update this before launch if needed to your final org namespace.

## Play Store Submission Docs

See `docs/playstore/` for:
- signing guide
- listing + screenshots checklist
- content rating + data safety prep
- release checklist
- privacy policy template
