import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suitmedia_test_app/main.dart';

void main() {
  Future<void> check(WidgetTester tester, String sentence) async {
    await tester.pumpWidget(const MainApp());
    await tester.enterText(find.byType(TextField).last, sentence);
    await tester.tap(find.text('CHECK'));
    await tester.pumpAndSettle();
  }

  testWidgets('dialog isPalindrome', (tester) async {
    await check(tester, 'kasur rusak');
    expect(find.text('isPalindrome'), findsOneWidget);
  });

  testWidgets('dialog not palindrome', (tester) async {
    await check(tester, 'suitmedia');
    expect(find.text('not palindrome'), findsOneWidget);
  });
}
