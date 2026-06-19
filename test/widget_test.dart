import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_calculator/app/app.dart';

void main() {
  testWidgets('Dashboard loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: SmartCalcApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('SmartCalc AI'), findsOneWidget);
    expect(
      find.text('Your All-in-One Productivity Toolkit'),
      findsOneWidget,
    );
    expect(find.text('Explore Modules'), findsOneWidget);
    expect(find.text('Standard Calculator'), findsOneWidget);
  });
}
