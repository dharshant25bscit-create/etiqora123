import 'package:etiqora/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Etiqora splash screen transitions to home screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EtiqoraApp());

    expect(find.text('Etiqora'), findsOneWidget);
    expect(find.text('CULTURAL ATLAS'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.text('Cultural Guides'), findsOneWidget);
    expect(find.text('Japan'), findsWidgets);
  });
}
