import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:meme_reaction_rush/app.dart';

void main() {
  testWidgets('shows core game shell', (tester) async {
    await tester.pumpWidget(const MemeReactionRushApp());
    await tester.pumpAndSettle();

    expect(find.text('Meme Reaction Rush'), findsOneWidget);
    expect(find.text('Meme Prompt'), findsOneWidget);
    expect(find.byTooltip('Settings'), findsOneWidget);
  });

  testWidgets('small layout still renders without overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MemeReactionRushApp());
    await tester.pumpAndSettle();

    expect(find.text('Meme Prompt'), findsOneWidget);
  });
}
