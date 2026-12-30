import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user_page.dart';

class UserService {
  UserService({http.Client? client, this._apiKey = _envApiKey})
    : _client = client ?? http.Client();

  // Diisi saat build lewat --dart-define-from-file=.env
  static const _envApiKey = String.fromEnvironment('REQRES_API_KEY');

  final http.Client _client;
  final String _apiKey;

  Future<UserPage> fetchUsers({required int page, int perPage = 10}) async {
    final uri = Uri.https('reqres.in', '/api/users', {
      'page': '$page',
      'per_page': '$perPage',
    });

    final response = await _client
        .get(uri, headers: {'x-api-key': _apiKey})
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw UserServiceException(response.statusCode);
    }

    return UserPage.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  void dispose() => _client.close();
}

class UserServiceException implements Exception {
  const UserServiceException(this.statusCode);

  final int statusCode;

  @override
  String toString() => 'UserServiceException: HTTP $statusCode';
}
