import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:suitmedia_test_app/providers/user_provider.dart';
import 'package:suitmedia_test_app/screens/third_screen.dart';
import 'package:suitmedia_test_app/services/user_service.dart';

http.Response page(List<int> ids, int totalPages) => http.Response(
  jsonEncode({
    'total_pages': totalPages,
    'data': [
      for (final id in ids)
        {
          'id': id,
          'email': 'user$id@mail.com',
          'first_name': 'User',
          'last_name': '$id',
          'avatar': 'https://example.com/$id.jpg',
        },
    ],
  }),
  200,
);

Future<void> pumpThird(WidgetTester tester, MockClientHandler handler) async {
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: MaterialApp(
        home: ThirdScreen(service: UserService(client: MockClient(handler))),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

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

  testWidgets('memuat halaman berikutnya lalu berhenti', (tester) async {
    final requested = <String>[];
    await pumpThird(tester, (request) async {
      final number = request.url.queryParameters['page']!;
      requested.add(number);
      return number == '1' ? page([1, 2], 2) : page([3], 2);
    });

    expect(find.text('User 3'), findsOneWidget);
    expect(requested, ['1', '2']);
  });

  testWidgets('pull to refresh mengulang dari halaman 1', (tester) async {
    var calls = 0;
    await pumpThird(tester, (_) async => page([++calls], 1));

    await tester.fling(find.text('User 1'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();

    expect(find.text('User 2'), findsOneWidget);
    expect(find.text('User 1'), findsNothing);
  });

  testWidgets('empty state', (tester) async {
    await pumpThird(tester, (_) async => page([], 0));
    expect(find.text('Belum ada data user'), findsOneWidget);
  });

  testWidgets('error lalu coba lagi', (tester) async {
    var calls = 0;
    await pumpThird(
      tester,
      (_) async => ++calls == 1 ? http.Response('', 500) : page([1], 1),
    );

    await tester.tap(find.text('Coba lagi'));
    await tester.pumpAndSettle();
    expect(find.text('User 1'), findsOneWidget);
  });
}
