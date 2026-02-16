import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/logging/app_logger.dart';

class LocalScoreRepository {
  static const _bestScoreKey = 'best_score';
  static const _soundEnabledKey = 'sound_enabled';
  static const _hapticsEnabledKey = 'haptics_enabled';

  Future<int> getBestScore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final score = prefs.getInt(_bestScoreKey) ?? 0;
      return score < 0 ? 0 : score;
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to load best score, using fallback.',
        level: LogLevel.warning,
        error: error,
        stackTrace: stackTrace,
      );
      return 0;
    }
  }

  Future<void> saveBestScore(int score) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_bestScoreKey, score < 0 ? 0 : score);
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to persist best score.',
        level: LogLevel.error,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> resetBestScore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_bestScoreKey, 0);
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to reset best score.',
        level: LogLevel.error,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<bool> getSoundEnabled() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_soundEnabledKey) ?? true;
    } catch (_) {
      return true;
    }
  }

  Future<void> saveSoundEnabled(bool enabled) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_soundEnabledKey, enabled);
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to persist sound setting.',
        level: LogLevel.warning,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<bool> getHapticsEnabled() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_hapticsEnabledKey) ?? true;
    } catch (_) {
      return true;
    }
  }

  Future<void> saveHapticsEnabled(bool enabled) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_hapticsEnabledKey, enabled);
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to persist haptics setting.',
        level: LogLevel.warning,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
