import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_demo/main.dart';

void main() {
  testWidgets('Home page shows the correct title and button', (WidgetTester tester) async {
    await tester.pumpWidget(const ECoffeeApp());

    expect(find.text('E-Coffee Home'), findsOneWidget);
    expect(find.text('Click Me'), findsOneWidget);

    await tester.tap(find.text('Click Me'));
    await tester.pump();

    expect(find.text('Welcome to E-Coffee! ☕'), findsOneWidget);
  });
}
