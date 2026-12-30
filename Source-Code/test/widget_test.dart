import 'package:etiqora/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Etiqora home screen displays title and cultural guides',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EtiqoraApp());

    expect(find.text('Etiqora'), findsOneWidget);
    expect(find.text('Cultural Guides'), findsOneWidget);
    expect(find.text('Japan'), findsWidgets);
  });
}
