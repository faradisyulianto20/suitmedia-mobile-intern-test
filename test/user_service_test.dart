import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:suitmedia_test_app/services/user_service.dart';

void main() {
  test('mengirim parameter dan header, lalu membaca data', () async {
    late http.Request sent;
    final service = UserService(
      apiKey: 'test-key',
      client: MockClient((request) async {
        sent = request;
        return http.Response(
          jsonEncode({
            'total_pages': 2,
            'data': [
              {
                'id': 1,
                'email': 'george.bluth@reqres.in',
                'first_name': 'George',
                'last_name': 'Bluth',
                'avatar': 'https://reqres.in/img/faces/1-image.jpg',
              },
            ],
          }),
          200,
        );
      }),
    );

    final result = await service.fetchUsers(page: 2);

    expect(sent.url.queryParameters, {'page': '2', 'per_page': '10'});
    expect(sent.headers['x-api-key'], 'test-key');
    expect(result.totalPages, 2);
    expect(result.users.single.fullName, 'George Bluth');
  });

  test('melempar exception kalau status bukan 200', () {
    final service = UserService(
      client: MockClient((_) async => http.Response('', 401)),
    );

    expect(service.fetchUsers(page: 1), throwsA(isA<UserServiceException>()));
  });
}
