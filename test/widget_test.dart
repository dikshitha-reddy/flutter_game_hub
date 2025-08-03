import 'package:flutter_test/flutter_test.dart';
import 'package:dikshitha/main.dart'; // Replace with your package name

void main() {
  testWidgets('Calculator app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorPage()); // Use CalculatorPage

    expect(find.text('0.00'), findsOneWidget);

    await tester.tap(find.text('7'));
    await tester.pump();
    expect(find.text('7.00'), findsOneWidget);

    await tester.tap(find.text('+'));
    await tester.pump();

    await tester.tap(find.text('3'));
    await tester.pump();

    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('10.00'), findsOneWidget);
  });
}
