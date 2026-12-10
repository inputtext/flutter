import 'package:flutter_test/flutter_test.dart';
import 'package:pixelpulse/main.dart';

void main() {
  testWidgets('Capsule expands and collapses', (tester) async {
    await tester.pumpWidget(const PixelPulse());
    final message = find.text('No media connected');
    expect(message, findsNothing);
    await tester.tap(find.bySemanticsLabel('Expand capsule'));
    await tester.pumpAndSettle();
    expect(message, findsOneWidget);
    await tester.tap(find.bySemanticsLabel(RegExp('Collapse capsule')));
    await tester.pumpAndSettle();
    expect(message, findsNothing);
  });
}
