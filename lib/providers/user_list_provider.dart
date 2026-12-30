import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../services/user_service.dart';

/// State daftar user di layar ketiga.
class UserListProvider extends ChangeNotifier {
  UserListProvider(this._service);

  final UserService _service;

  List<User> _users = [];
  bool _isLoading = false;
  String? _error;
  bool _disposed = false;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final page = await _service.fetchUsers(page: 1);
      _users = page.users;
    } catch (e) {
      debugPrint('Gagal memuat user: $e');
      _error = 'Gagal memuat data.';
    }

    // Layar bisa saja sudah ditutup saat request selesai.
    if (_disposed) return;
    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _service.dispose();
    super.dispose();
  }
}
