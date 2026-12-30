import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../services/user_service.dart';

/// State daftar user di layar ketiga: data, halaman, loading, dan error.
class UserListProvider extends ChangeNotifier {
  UserListProvider(this._service);

  final UserService _service;

  final List<User> _users = [];
  bool _isLoading = false;
  String? _error;
  int _page = 0;
  int _totalPages = 1;
  int _requestId = 0;
  bool _disposed = false;

  List<User> get users => List.unmodifiable(_users);
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasMore => _page < _totalPages;

  /// Memuat ulang dari halaman pertama.
  Future<void> refresh() => _load(1);

  Future<void> loadMore() async {
    // Cegah request ganda, dan jangan mengulang otomatis setelah error.
    if (_isLoading || _error != null || !hasMore) return;
    await _load(_page + 1);
  }

  /// Mengulang halaman yang gagal.
  Future<void> retry() => _load(_users.isEmpty ? 1 : _page + 1);

  Future<void> _load(int page) async {
    final requestId = ++_requestId;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _service.fetchUsers(page: page);
      // Abaikan jawaban lama, misalnya refresh saat halaman lain masih dimuat.
      if (_disposed || requestId != _requestId) return;
      if (page == 1) _users.clear();
      _users.addAll(result.users);
      _page = page;
      _totalPages = result.totalPages;
    } catch (e) {
      if (_disposed || requestId != _requestId) return;
      debugPrint('Gagal memuat user: $e');
      _error = 'Gagal memuat data. Periksa koneksi internet.';
    }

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
