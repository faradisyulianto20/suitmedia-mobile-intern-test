import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_list_provider.dart';
import '../providers/user_provider.dart';
import '../services/user_service.dart';
import '../widgets/user_tile.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key, this.service});

  /// Bisa diganti saat test.
  final UserService? service;

  @override
  Widget build(BuildContext context) {
    // Provider ini hanya hidup selama layar ketiga terbuka.
    return ChangeNotifierProvider(
      create: (_) => UserListProvider(service ?? UserService())..load(),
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

  @override
  Widget build(BuildContext context) {
    final list = context.watch<UserListProvider>();

    if (list.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (list.error != null) {
      return Center(child: Text(list.error!));
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: list.users.length,
      separatorBuilder: (_, _) => const Divider(),
      itemBuilder: (context, index) {
        final user = list.users[index];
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
