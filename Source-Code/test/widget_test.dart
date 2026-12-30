import 'package:etiqora/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Etiqora navigates splash -> onboarding -> login -> shell tabs',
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

    // Continue as guest into bottom-nav shell
    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();

    // Home tab
    expect(find.text('Welcome, Explorer'), findsOneWidget);
    expect(find.text('Featured Cultures'), findsOneWidget);

    // Explore tab
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Countries'), findsOneWidget);

    // Learn tab
    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Interactive Quiz'), findsOneWidget);

    // Favorites tab
    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Favorites'), findsOneWidget);

    // Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('My Profile'), findsOneWidget);
  });
}
