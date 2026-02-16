import 'package:flutter_test/flutter_test.dart';
import 'package:meme_reaction_rush/app.dart';

void main() {
  testWidgets('shows game title and prompt label', (tester) async {
    await tester.pumpWidget(const MemeReactionRushApp());
    await tester.pumpAndSettle();

    expect(find.text('Meme Reaction Rush'), findsOneWidget);
    expect(find.text('Meme Prompt'), findsOneWidget);
  });
}
