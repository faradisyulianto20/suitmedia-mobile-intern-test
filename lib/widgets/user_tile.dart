import 'package:flutter/material.dart';

import '../models/user.dart';
import '../theme/app_colors.dart';

/// Satu baris user: avatar, nama, dan email.
class UserTile extends StatelessWidget {
  const UserTile({super.key, required this.user, required this.onTap});

  final User user;
  final VoidCallback onTap;

  static const _avatarSize = 49.0;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        child: Row(
          children: [
            ClipOval(
              child: Image.network(
                user.avatar,
                width: _avatarSize,
                height: _avatarSize,
                fit: BoxFit.cover,
                // Ikon user kalau gambar gagal dimuat.
                errorBuilder: (_, _, _) => const ColoredBox(
                  color: AppColors.border,
                  child: SizedBox.square(
                    dimension: _avatarSize,
                    child: Icon(Icons.person, color: AppColors.textSecondary),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.fullName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.email.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.email,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
