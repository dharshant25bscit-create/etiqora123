import 'package:etiqora/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Etiqora splash flows through onboarding to home screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EtiqoraApp());

    expect(find.text('Etiqora'), findsOneWidget);
    expect(find.text('CULTURAL ATLAS'), findsOneWidget);

    // Advance past splash screen to onboarding slide 1
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.text('DISCOVER'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    // Move to slide 2
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('LEARN'), findsOneWidget);

    // Move to slide 3
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('RESPECT'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    // Enter home screen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Cultural Guides'), findsOneWidget);
    expect(find.text('Japan'), findsWidgets);
  });
}
