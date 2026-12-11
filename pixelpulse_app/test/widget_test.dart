import 'package:flutter_test/flutter_test.dart';
import 'package:pixelpulse/main.dart';

void main() {
  testWidgets('Minimal island settings render', (tester) async {
    await tester.pumpWidget(const PixelPulse());
    expect(find.text('PixelPulse'), findsOneWidget);
    expect(find.text('Island'), findsOneWidget);
    expect(find.text('Preview'), findsOneWidget);
  });

  testWidgets('Capsule expands and collapses', (tester) async {
    await tester.pumpWidget(const PixelPulse());
    await tester.tap(find.bySemanticsLabel('Expand capsule'));
    await tester.pumpAndSettle();
    expect(find.text('No media connected'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Collapse capsule'));
    await tester.pumpAndSettle();
    expect(find.text('No media connected'), findsNothing);
  });

  testWidgets('Charging demo can be selected', (tester) async {
    await tester.pumpWidget(const PixelPulse());
    await tester.tap(find.text('Charging'));
    await tester.pumpAndSettle();
    expect(find.text('82% · Demo'), findsOneWidget);
  });
}
