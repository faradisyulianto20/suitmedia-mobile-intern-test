import 'user.dart';

/// Satu halaman hasil GET /api/users.
class UserPage {
  const UserPage({required this.users, required this.totalPages});

  factory UserPage.fromJson(Map<String, dynamic> json) {
    return UserPage(
      users: (json['data'] as List<dynamic>)
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList(),
      totalPages: json['total_pages'] as int,
    );
  }

  final List<User> users;
  final int totalPages;
}
