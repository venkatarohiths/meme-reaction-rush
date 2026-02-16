import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:meme_reaction_rush/features/game/data/local_score_repository.dart';
import 'package:meme_reaction_rush/features/game/data/sfx_service.dart';
import 'package:meme_reaction_rush/features/game/domain/meme_question.dart';
import 'package:meme_reaction_rush/features/game/presentation/game_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeSfxService extends SfxService {
  _FakeSfxService() : super();

  int correctCalls = 0;
  int wrongCalls = 0;

  @override
  Future<void> playCorrect({required bool enabled}) async {
    if (enabled) correctCalls++;
  }

  @override
  Future<void> playWrong({required bool enabled}) async {
    if (enabled) wrongCalls++;
  }

  @override
  Future<void> dispose() async {}
}

class _ThrowingRepository extends LocalScoreRepository {
  @override
  Future<int> getBestScore() async => 0;

  @override
  Future<bool> getSoundEnabled() async => true;

  @override
  Future<bool> getHapticsEnabled() async => true;

  @override
  Future<void> saveBestScore(int score) async => throw Exception('bad write');

  @override
  Future<void> saveSoundEnabled(bool enabled) async =>
      throw Exception('bad write');

  @override
  Future<void> saveHapticsEnabled(bool enabled) async =>
      throw Exception('bad write');

  @override
  Future<void> resetBestScore() async => throw Exception('bad write');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  GameController createController({
    LocalScoreRepository? repo,
    List<MemeQuestion>? questions,
    _FakeSfxService? sfx,
  }) {
    return GameController(
      scoreRepository: repo ?? LocalScoreRepository(),
      sfxService: sfx ?? _FakeSfxService(),
      questionProvider: questions == null ? null : () => questions,
      random: Random(1),
    );
  }

  test('timer boundary at 0 finishes round and clamps to 0', () async {
    final controller = createController();
    await controller.init();

    for (var i = 0; i < GameController.roundDurationSeconds + 2; i++) {
      await controller.onTick();
    }

    expect(controller.remainingSeconds, 0);
    expect(controller.isFinished, isTrue);

    controller.dispose();
  });

  test('rapid taps only process one answer at a time', () async {
    final sfx = _FakeSfxService();
    final controller = createController(sfx: sfx);
    await controller.init();

    final current = controller.currentQuestion!;
    final wrongIndex = (current.correctIndex + 1) % current.choices.length;

    await Future.wait([
      controller.answer(wrongIndex),
      controller.answer(wrongIndex),
      controller.answer(wrongIndex),
    ]);

    expect(controller.streak, 0);
    expect(controller.score, 0);
    expect(sfx.wrongCalls, 1);

    controller.dispose();
  });

  test('empty prompt set falls back safely', () async {
    final controller = createController(questions: []);
    await controller.init();

    expect(controller.currentQuestion, isNotNull);
    expect(controller.currentQuestion!.choices.length, 1);

    controller.dispose();
  });

  test('toggle state persists across re-init', () async {
    var controller = createController();
    await controller.init();

    await controller.toggleSound();
    await controller.toggleHaptics();
    expect(controller.soundEnabled, isFalse);
    expect(controller.hapticsEnabled, isFalse);
    controller.dispose();

    controller = createController();
    await controller.init();
    expect(controller.soundEnabled, isFalse);
    expect(controller.hapticsEnabled, isFalse);

    controller.dispose();
  });

  test('reset best score flow resets persisted best score', () async {
    final controller = createController();
    await controller.init();

    // Force a positive score and save it as best via finish flow.
    await controller.answer(controller.currentQuestion!.correctIndex);
    while (!controller.isFinished) {
      await controller.onTick();
    }
    expect(controller.bestScore, greaterThan(0));

    await controller.resetBestScore();
    expect(controller.bestScore, 0);

    controller.dispose();

    final reloaded = createController();
    await reloaded.init();
    expect(reloaded.bestScore, 0);
    reloaded.dispose();
  });

  test('pause and resume timer behavior', () async {
    final controller = createController();
    await controller.init();

    controller.pauseTimer();
    final before = controller.remainingSeconds;
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    expect(controller.remainingSeconds, before);

    controller.resumeTimer();
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    expect(controller.remainingSeconds, lessThan(before));

    controller.dispose();
  });

  test('repository write failures do not crash core flows', () async {
    final controller = createController(repo: _ThrowingRepository());
    await controller.init();

    await controller.toggleSound();
    await controller.toggleHaptics();
    await controller.resetBestScore();

    while (!controller.isFinished) {
      await controller.onTick();
    }

    expect(controller.isFinished, isTrue);
    controller.dispose();
  });
}
