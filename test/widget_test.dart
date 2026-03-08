import 'package:flutter_test/flutter_test.dart';
import 'package:pantrypilot/main.dart';

void main() {
  testWidgets('PantryPilot smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PantryPilotApp());
    expect(find.byType(PantryPilotApp), findsOneWidget);
  });
}
