import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../core/logging/app_logger.dart';
import '../data/local_score_repository.dart';
import '../data/question_bank.dart';
import '../data/sfx_service.dart';
import '../domain/meme_question.dart';

typedef QuestionProvider = List<MemeQuestion> Function();

class GameController extends ChangeNotifier {
  GameController({
    required LocalScoreRepository scoreRepository,
    SfxService? sfxService,
    QuestionProvider? questionProvider,
    Random? random,
  }) : _scoreRepository = scoreRepository,
       _sfxService = sfxService ?? SfxService(),
       _questionProvider = questionProvider ?? (() => QuestionBank.questions),
       _random = random ?? Random();

  static const int roundDurationSeconds = 20;

  final LocalScoreRepository _scoreRepository;
  final SfxService _sfxService;
  final QuestionProvider _questionProvider;
  final Random _random;

  Timer? _timer;
  int _remainingSeconds = roundDurationSeconds;
  int _score = 0;
  int _streak = 0;
  int _bestScore = 0;
  bool _isFinished = false;
  bool _hapticsEnabled = true;
  bool _soundEnabled = true;
  bool _answerLocked = false;
  MemeQuestion? _currentQuestion;

  int get remainingSeconds => _remainingSeconds;
  int get score => _score;
  int get streak => _streak;
  int get bestScore => _bestScore;
  bool get isFinished => _isFinished;
  bool get hapticsEnabled => _hapticsEnabled;
  bool get soundEnabled => _soundEnabled;
  MemeQuestion? get currentQuestion => _currentQuestion;

  Future<void> init() async {
    _bestScore = await _scoreRepository.getBestScore();
    _soundEnabled = await _scoreRepository.getSoundEnabled();
    _hapticsEnabled = await _scoreRepository.getHapticsEnabled();
    _nextQuestion();
    _startTimer();
    notifyListeners();
  }

  Future<void> toggleHaptics() async {
    _hapticsEnabled = !_hapticsEnabled;
    try {
      await _scoreRepository.saveHapticsEnabled(_hapticsEnabled);
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to persist haptics setting',
        level: LogLevel.warning,
        error: error,
        stackTrace: stackTrace,
      );
    }
    notifyListeners();
  }

  Future<void> toggleSound() async {
    _soundEnabled = !_soundEnabled;
    try {
      await _scoreRepository.saveSoundEnabled(_soundEnabled);
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to persist sound setting',
        level: LogLevel.warning,
        error: error,
        stackTrace: stackTrace,
      );
    }
    notifyListeners();
  }

  Future<void> resetBestScore() async {
    _bestScore = 0;
    try {
      await _scoreRepository.resetBestScore();
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to reset best score',
        level: LogLevel.warning,
        error: error,
        stackTrace: stackTrace,
      );
    }
    notifyListeners();
  }

  Future<void> answer(int selectedIndex) async {
    if (_isFinished || _currentQuestion == null || _answerLocked) return;
    _answerLocked = true;

    final isCorrect = selectedIndex == _currentQuestion!.correctIndex;
    if (isCorrect) {
      _streak++;
      _score += 10 + (_streak * 2);
      if (_hapticsEnabled) {
        HapticFeedback.lightImpact();
      }
      await _sfxService.playCorrect(enabled: _soundEnabled);
    } else {
      _streak = 0;
      _score = max(0, _score - 3);
      if (_hapticsEnabled) {
        HapticFeedback.heavyImpact();
      }
      await _sfxService.playWrong(enabled: _soundEnabled);
    }

    _nextQuestion();
    _answerLocked = false;
    notifyListeners();
  }

  Future<void> restart() async {
    _timer?.cancel();
    _remainingSeconds = roundDurationSeconds;
    _score = 0;
    _streak = 0;
    _isFinished = false;
    _answerLocked = false;
    _nextQuestion();
    _startTimer();
    notifyListeners();
  }

  void pauseTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void resumeTimer() {
    if (_isFinished || _timer != null) return;
    _startTimer();
  }

  void _nextQuestion() {
    final list = _questionProvider();
    if (list.isEmpty) {
      _currentQuestion = const MemeQuestion(
        prompt:
            'No prompts available right now. Tap "Run it back" after update.',
        choices: ['OK'],
        correctIndex: 0,
      );
      return;
    }
    _currentQuestion = list[_random.nextInt(list.length)];
  }

  @visibleForTesting
  Future<void> onTick() async {
    if (_isFinished) return;

    _remainingSeconds--;
    if (_remainingSeconds <= 0) {
      _remainingSeconds = 0;
      await _finishGame();
    }
    notifyListeners();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      await onTick();
    });
  }

  Future<void> _finishGame() async {
    _timer?.cancel();
    _timer = null;
    _isFinished = true;
    if (_score > _bestScore) {
      _bestScore = _score;
      try {
        await _scoreRepository.saveBestScore(_bestScore);
      } catch (error, stackTrace) {
        AppLogger.log(
          'Failed to persist best score',
          level: LogLevel.warning,
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    unawaited(_sfxService.dispose());
    super.dispose();
  }
}
