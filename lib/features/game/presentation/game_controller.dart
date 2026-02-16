import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../data/local_score_repository.dart';
import '../data/question_bank.dart';
import '../domain/meme_question.dart';

class GameController extends ChangeNotifier {
  GameController({required LocalScoreRepository scoreRepository})
    : _scoreRepository = scoreRepository;

  static const int roundDurationSeconds = 20;

  final LocalScoreRepository _scoreRepository;
  final Random _random = Random();

  Timer? _timer;
  int _remainingSeconds = roundDurationSeconds;
  int _score = 0;
  int _streak = 0;
  int _bestScore = 0;
  bool _isFinished = false;
  bool _hapticsEnabled = true;
  bool _soundEnabled = true;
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
    _nextQuestion();
    _startTimer();
    notifyListeners();
  }

  void toggleHaptics() {
    _hapticsEnabled = !_hapticsEnabled;
    notifyListeners();
  }

  void toggleSound() {
    _soundEnabled = !_soundEnabled;
    notifyListeners();
  }

  void answer(int selectedIndex) {
    if (_isFinished || _currentQuestion == null) return;

    final isCorrect = selectedIndex == _currentQuestion!.correctIndex;
    if (isCorrect) {
      _streak++;
      _score += 10 + (_streak * 2);
      if (_hapticsEnabled) {
        HapticFeedback.lightImpact();
      }
    } else {
      _streak = 0;
      _score = max(0, _score - 3);
      if (_hapticsEnabled) {
        HapticFeedback.heavyImpact();
      }
    }

    _nextQuestion();
    notifyListeners();
  }

  Future<void> restart() async {
    _timer?.cancel();
    _remainingSeconds = roundDurationSeconds;
    _score = 0;
    _streak = 0;
    _isFinished = false;
    _nextQuestion();
    _startTimer();
    notifyListeners();
  }

  void _nextQuestion() {
    final list = QuestionBank.questions;
    _currentQuestion = list[_random.nextInt(list.length)];
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      _remainingSeconds--;

      if (_remainingSeconds <= 0) {
        _remainingSeconds = 0;
        await _finishGame();
      }
      notifyListeners();
    });
  }

  Future<void> _finishGame() async {
    _timer?.cancel();
    _isFinished = true;
    if (_score > _bestScore) {
      _bestScore = _score;
      await _scoreRepository.saveBestScore(_bestScore);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
