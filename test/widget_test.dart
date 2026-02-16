import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meme_reaction_rush/app.dart';

void main() {
  testWidgets('shows core game shell', (tester) async {
    await tester.pumpWidget(const MemeReactionRushApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Meme Reaction Rush'), findsOneWidget);
    expect(find.byTooltip('Settings'), findsOneWidget);
    expect(
      find.text('Meme Prompt').evaluate().isNotEmpty ||
          find.byType(CircularProgressIndicator).evaluate().isNotEmpty,
      isTrue,
    );
  });

  testWidgets('small layout still renders without overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MemeReactionRushApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Meme Reaction Rush'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
