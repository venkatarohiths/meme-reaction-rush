import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/game/presentation/game_page.dart';

class MemeReactionRushApp extends StatelessWidget {
  const MemeReactionRushApp({super.key});

  @override
  Widget build(BuildContext context) {
    ErrorWidget.builder = (FlutterErrorDetails details) => Material(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            'Unexpected rendering issue. Please restart the round.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );

    return MaterialApp(
      title: 'Meme Reaction Rush',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const GamePage(),
    );
  }
}
