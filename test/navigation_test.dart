import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suitmedia_test_app/main.dart';

void main() {
  testWidgets('nama dari layar 1 tampil di layar 2', (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.enterText(find.byType(TextField).first, 'John Doe');
    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('John Doe'), findsOneWidget);
    expect(find.text('Selected User Name'), findsOneWidget);

    await tester.tap(find.text('Choose a User'));
    await tester.pumpAndSettle();
    expect(find.text('Third Screen'), findsOneWidget);
  });
}
