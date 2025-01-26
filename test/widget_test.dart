// widget_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:dikshitha/main.dart'; // Replace with your app's package name

void main() {
  testWidgets('Calculator app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    // Verify the initial output is '0'.
    expect(find.text('0.00'), findsOneWidget);

    // Tap on button '7'.
    await tester.tap(find.text('7'));
    await tester.pump();

    // Verify the output is updated.
    expect(find.text('7.00'), findsOneWidget);

    // Tap on '+'.
    await tester.tap(find.text('+'));
    await tester.pump();

    // Tap on '3'.
    await tester.tap(find.text('3'));
    await tester.pump();

    // Tap '=' and verify the result.
    await tester.tap(find.text('='));
    await tester.pump();
    expect(find.text('10.00'), findsOneWidget);
  });
}
