import 'package:etiqora/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Etiqora flows from splash to onboarding to login to home',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EtiqoraApp());

    expect(find.text('Etiqora'), findsOneWidget);
    expect(find.text('CULTURAL ATLAS'), findsOneWidget);

    // Advance past splash screen to onboarding
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.text('DISCOVER'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('LEARN'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('RESPECT'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    // Login screen
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);

    // Continue as guest into home screen
    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Explorer'), findsOneWidget);
    expect(find.text('Featured Cultures'), findsOneWidget);
    expect(find.text('Explore Categories'), findsOneWidget);
    expect(find.text('Popular Etiquette Guides'), findsOneWidget);
    expect(find.text('Recommended Articles'), findsOneWidget);
  });
}
