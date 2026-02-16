import 'dart:async';

import 'package:flutter/material.dart';

import '../data/local_score_repository.dart';
import 'game_controller.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late final GameController _controller;

  @override
  void initState() {
    super.initState();
    _controller = GameController(scoreRepository: LocalScoreRepository());
    unawaited(_controller.init());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meme Reaction Rush'),
        actions: [
          IconButton(
            tooltip: 'Toggle haptics',
            onPressed: _controller.toggleHaptics,
            icon: AnimatedBuilder(
              animation: _controller,
              builder: (_, _) => Icon(
                _controller.hapticsEnabled
                    ? Icons.vibration
                    : Icons.phone_disabled,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Toggle sound (placeholder)',
            onPressed: _controller.toggleSound,
            icon: AnimatedBuilder(
              animation: _controller,
              builder: (_, _) => Icon(
                _controller.soundEnabled ? Icons.volume_up : Icons.volume_off,
              ),
            ),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (_, _) {
          if (_controller.isFinished) {
            return _EndRoundView(controller: _controller);
          }

          final question = _controller.currentQuestion;
          if (question == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFFE8F7),
                  Color(0xFFE8F7FF),
                  Color(0xFFFFF9E6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _Header(controller: _controller),
                  const SizedBox(height: 20),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      switchInCurve: Curves.easeOutBack,
                      child: Card(
                        key: ValueKey(question.prompt),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Meme Prompt',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                question.prompt,
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                              ),
                              const Spacer(),
                              for (
                                var i = 0;
                                i < question.choices.length;
                                i++
                              ) ...[
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () => _controller.answer(i),
                                    child: Text(question.choices[i]),
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],
                              const Text(
                                'TODO(asset): Replace with original sticker art/audio pack before release.',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _Tag(label: 'Time ${controller.remainingSeconds}s'),
            _Tag(label: 'Score ${controller.score}'),
            _Tag(label: 'Streak x${controller.streak}'),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          minHeight: 12,
          borderRadius: BorderRadius.circular(99),
          value:
              controller.remainingSeconds / GameController.roundDurationSeconds,
        ),
      ],
    );
  }
}

class _EndRoundView extends StatelessWidget {
  const _EndRoundView({required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Round Over 🔥',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                Text('Score: ${controller.score}'),
                Text('Best: ${controller.bestScore}'),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: controller.restart,
                  icon: const Icon(Icons.replay),
                  label: const Text('Run it back'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
    );
  }
}
