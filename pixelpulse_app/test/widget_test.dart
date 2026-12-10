import 'package:flutter_test/flutter_test.dart';
import 'package:pixelpulse/main.dart';

void main() {
  testWidgets('PixelPulse renders the new studio', (tester) async {
    await tester.pumpWidget(const PixelPulse());
    expect(find.text('pixelpulse.'), findsOneWidget);
    expect(find.text('Your phone,\nwith personality.'), findsOneWidget);
    expect(find.text('Try an event'), findsOneWidget);
  });

  testWidgets('Capsule expands and collapses', (tester) async {
    await tester.pumpWidget(const PixelPulse());
    final message = find.text('No media connected');
    expect(message, findsNothing);
    await tester.tap(find.bySemanticsLabel('Expand capsule'));
    await tester.pumpAndSettle();
    expect(message, findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Collapse capsule'));
    await tester.pumpAndSettle();
    expect(message, findsNothing);
  });
}
