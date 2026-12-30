import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_list_provider.dart';
import '../providers/user_provider.dart';
import '../services/user_service.dart';
import '../widgets/retry_message.dart';
import '../widgets/user_tile.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key, this.service});

  /// Bisa diganti saat test.
  final UserService? service;

  @override
  Widget build(BuildContext context) {
    // Provider ini hanya hidup selama layar ketiga terbuka.
    return ChangeNotifierProvider(
      create: (_) => UserListProvider(service ?? UserService())..refresh(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Back',
            icon: const Icon(Icons.arrow_back_ios_new, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text('Third Screen'),
        ),
        body: const SafeArea(child: _UserList()),
      ),
    );
  }
}

class _UserList extends StatelessWidget {
  const _UserList();

  /// Jarak dari ujung bawah untuk mulai memuat halaman berikutnya.
  static const _loadMoreThreshold = 200.0;

  @override
  Widget build(BuildContext context) {
    final list = context.watch<UserListProvider>();

    return RefreshIndicator(
      onRefresh: list.refresh,
      child: NotificationListener<Notification>(
        onNotification: (notification) {
          // ScrollMetricsNotification menangani list yang belum penuh.
          final metrics = switch (notification) {
            ScrollNotification n => n.metrics,
            ScrollMetricsNotification n => n.metrics,
            _ => null,
          };
          if (metrics != null && metrics.extentAfter < _loadMoreThreshold) {
            // Ditunda supaya state tidak berubah saat layar sedang disusun.
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) list.loadMore();
            });
          }
          return false;
        },
        child: list.users.isEmpty ? _buildPlaceholder(list) : _buildUsers(list),
      ),
    );
  }

  /// Loading awal, error, atau data kosong. Tetap bisa ditarik untuk refresh.
  Widget _buildPlaceholder(UserListProvider list) {
    final Widget content;
    if (list.isLoading) {
      content = const CircularProgressIndicator();
    } else if (list.error != null) {
      content = RetryMessage(message: list.error!, onRetry: list.retry);
    } else {
      content = const Text('Belum ada data user');
    }

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(child: content),
        ),
      ],
    );
  }

  Widget _buildUsers(UserListProvider list) {
    final users = list.users;
    // Baris tambahan di bawah untuk loading atau error halaman berikutnya.
    final showFooter = list.isLoading || list.error != null;

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: users.length + (showFooter ? 1 : 0),
      separatorBuilder: (_, _) => const Divider(),
      itemBuilder: (context, index) {
        if (index == users.length) {
          if (list.error != null) {
            return RetryMessage(message: list.error!, onRetry: list.retry);
          }
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final user = users[index];
        return UserTile(
          user: user,
          onTap: () {
            context.read<UserProvider>().selectUser(user.fullName);
            // Kembali ke Layar 2 yang sudah ada, bukan membuat layar baru.
            Navigator.pop(context);
          },
        );
      },
    );
  }
}
