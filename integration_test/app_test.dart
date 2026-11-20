import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_application_1/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('full user flow enters name and shows greeting', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('name_field')), 'Gulstan');
    await tester.tap(find.byKey(const Key('submit_btn')));
    await tester.pumpAndSettle();

    expect(find.text('Привет, Gulstan!'), findsOneWidget);
  });
}