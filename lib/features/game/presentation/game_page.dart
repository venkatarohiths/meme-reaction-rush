import 'dart:async';

import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/logging/app_logger.dart';
import '../data/local_score_repository.dart';
import 'game_controller.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with WidgetsBindingObserver {
  late final GameController _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = GameController(scoreRepository: LocalScoreRepository());
    unawaited(_controller.init());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden) {
      _controller.pauseTimer();
    } else if (state == AppLifecycleState.resumed) {
      _controller.resumeTimer();
    }
  }

  Future<void> _openSettingsSheet() async {
    final package = await PackageInfo.fromPlatform();
    if (!mounted) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (_, _) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Settings',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    title: const Text('Sound effects'),
                    value: _controller.soundEnabled,
                    onChanged: (_) => unawaited(_controller.toggleSound()),
                  ),
                  SwitchListTile(
                    title: const Text('Haptics'),
                    value: _controller.hapticsEnabled,
                    onChanged: (_) => unawaited(_controller.toggleHaptics()),
                  ),
                  ListTile(
                    leading: const Icon(Icons.restart_alt),
                    title: const Text('Reset best score'),
                    subtitle: const Text('Sets local best score back to 0'),
                    onTap: () async {
                      await _controller.resetBestScore();
                      if (mounted) {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Best score reset.')),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Version ${package.version} (${package.buildNumber})',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meme Reaction Rush'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: _openSettingsSheet,
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (_, _) {
          try {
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
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight - 8,
                          ),
                          child: Column(
                            children: [
                              _Header(controller: _controller),
                              const SizedBox(height: 20),
                              SizedBox(
                                height: constraints.maxHeight * 0.72,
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Meme Prompt',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleLarge,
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
                                                onPressed: () => unawaited(
                                                  _controller.answer(i),
                                                ),
                                                child: Text(
                                                  question.choices[i],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                          ],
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
                ),
              ),
            );
          } catch (error, stackTrace) {
            AppLogger.log(
              'Game UI fallback rendered after error.',
              level: LogLevel.error,
              error: error,
              stackTrace: stackTrace,
            );
            return _UiFailureFallback(onRetry: _controller.restart);
          }
        },
      ),
    );
  }
}

class _UiFailureFallback extends StatelessWidget {
  const _UiFailureFallback({required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.warning_amber_rounded, size: 48),
            const SizedBox(height: 12),
            const Text('Something went wrong rendering this round.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => unawaited(onRetry()),
              child: const Text('Retry round'),
            ),
          ],
        ),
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
                  onPressed: () => unawaited(controller.restart()),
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
