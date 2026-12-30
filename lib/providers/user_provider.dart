import 'package:flutter/foundation.dart';

/// Data yang dipakai bersama oleh beberapa layar.
class UserProvider extends ChangeNotifier {
  String _name = '';
  String? _selectedUserName;

  String get name => _name;
  String? get selectedUserName => _selectedUserName;

  void setName(String value) {
    _name = value.trim();
    notifyListeners();
  }

  void selectUser(String fullName) {
    _selectedUserName = fullName;
    notifyListeners();
  }
}
