import 'package:audioplayers/audioplayers.dart';

import '../../../core/logging/app_logger.dart';

class SfxService {
  SfxService({AudioPlayer? player}) : _player = player;

  AudioPlayer? _player;

  Future<void> playCorrect({required bool enabled}) async {
    if (!enabled) return;
    await _playAsset('audio/correct_tone.wav');
  }

  Future<void> playWrong({required bool enabled}) async {
    if (!enabled) return;
    await _playAsset('audio/wrong_tone.wav');
  }

  Future<void> _playAsset(String assetPath) async {
    try {
      _player ??= AudioPlayer();
      await _player!.stop();
      await _player!.play(AssetSource(assetPath));
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to play SFX: $assetPath',
        level: LogLevel.warning,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> dispose() async {
    final player = _player;
    if (player != null) {
      await player.dispose();
    }
  }
}
