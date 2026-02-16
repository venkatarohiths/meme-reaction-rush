# Toolchain Stabilization Notes (Host: macOS arm64)

## Current status
- Flutter SDK available locally: `/Users/roroagent/.openclaw/workspace/flutter-sdk/bin/flutter`
- Flutter/Dart run on `macos_arm64`.
- Android SDK is currently missing on this host; Android build/analyze tasks requiring SDK cannot complete until installed.

## Commands to normalize local environment

### Add Flutter to PATH
```bash
echo 'export PATH="/Users/roroagent/.openclaw/workspace/flutter-sdk/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

### Verify toolchain
```bash
flutter --version
dart --version
flutter doctor -v
```

### If Rosetta is needed for legacy Android tooling/plugins
(only if you hit x86_64-only tool issues)
```bash
softwareupdate --install-rosetta --agree-to-license
```

### Install Android SDK via Android Studio
1. Install Android Studio.
2. Install SDK Platform + Build-Tools + Command-line tools.
3. Set SDK path (if custom):
```bash
flutter config --android-sdk "$HOME/Library/Android/sdk"
flutter doctor -v
```

## Build blocker captured
- `flutter doctor -v` currently reports: **Unable to locate Android SDK**.
- Therefore `flutter build appbundle --release` is blocked on this host until SDK setup.
