import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:suitmedia_test_app/providers/user_provider.dart';
import 'package:suitmedia_test_app/screens/third_screen.dart';
import 'package:suitmedia_test_app/services/user_service.dart';

void main() {
  testWidgets('menampilkan user dan menyimpan yang dipilih', (tester) async {
    final userProvider = UserProvider();
    final client = MockClient(
      (_) async => http.Response(
        jsonEncode({
          'total_pages': 1,
          'data': [
            {
              'id': 1,
              'email': 'george.bluth@reqres.in',
              'first_name': 'George',
              'last_name': 'Bluth',
              'avatar': 'https://example.com/1.jpg',
            },
          ],
        }),
        200,
      ),
    );

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: userProvider,
        child: MaterialApp(
          home: ThirdScreen(service: UserService(client: client)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('GEORGE.BLUTH@REQRES.IN'), findsOneWidget);
    await tester.tap(find.text('George Bluth'));
    expect(userProvider.selectedUserName, 'George Bluth');
  });
}
