import 'package:flutter_test/flutter_test.dart';
import 'package:code/main.dart';

void main() {
  testWidgets('Wayfinder app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WayfinderApp());

    // Verify that the splash screen shows Wayfinder brand title.
    expect(find.text('Wayfinder'), findsOneWidget);
  });
}
