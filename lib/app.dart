import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/game/presentation/game_page.dart';

class MemeReactionRushApp extends StatelessWidget {
  const MemeReactionRushApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meme Reaction Rush',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const GamePage(),
    );
  }
}
