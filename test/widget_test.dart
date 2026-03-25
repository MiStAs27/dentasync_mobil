// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:dentasync/main.dart';

void main() {
  testWidgets('DentaSync pantalla de inicio smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DentaSyncApp());

    expect(find.text('DentaSync'), findsOneWidget);
    expect(find.text('Tu consultorio, conectado.'), findsOneWidget);
    expect(find.text('Soy Paciente'), findsOneWidget);
    expect(find.text('Soy Odontólogo'), findsOneWidget);
  });
}
