// lib/experiment/exp3_casher/pages/user_management_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/auth_model.dart';
import '../routes/auth_provider.dart';
import '../routes/usermanage_provider.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // HANYA AuthProvider yang di-listening di root build
    final authProvider = Provider.of<AuthProvider>(context);
    final currentUser = authProvider.user;

    // Cek apakah user adalah owner - HARUS di root build
    if (currentUser?.role != 'owner') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Hanya owner yang bisa mengakses fitur ini'),
            backgroundColor: Colors.red,
          ),
        );
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Gunakan Consumer untuk UserManageProvider agar tidak rebuild ketika auth berubah
    return Consumer<UserManageProvider>(
      builder: (context, userManageProvider, child) {
        final users = userManageProvider.getAllUsers();

        return Scaffold(
          drawer: _buildDrawer(context),
          appBar: AppBar(
            title: const Text('Manajemen User'),
            backgroundColor: Colors.blue[700],
            foregroundColor: Colors.white,
          ),
          body: users.isEmpty
              ? const Center(
                  child: Text(
                    'Belum ada user terdaftar',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              user.role == 'owner' ? Colors.blue : Colors.green,
                          child: Text(
                            user.name[0].toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          user.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.email),
                            Text(
                              'Role: ${user.role}',
                              style: TextStyle(
                                color: user.role == 'owner'
                                    ? Colors.blue
                                    : Colors.green,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        trailing: user.role != 'owner'
                            ? IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => _showDeleteDialog(
                                  context,
                                  user,
                                  userManageProvider,
                                ),
                              )
                            : null,
                      ),
                    );
                  },
                ),
        );
      },
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    User user,
    UserManageProvider userManageProvider,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hapus User'),
          content: Text('Yakin ingin menghapus user ${user.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                final success = await userManageProvider.deleteUser(user.id);
                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('User ${user.name} berhasil dihapus'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Gagal menghapus user'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDrawer(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.blue),
            child: Consumer<AuthProvider>(
              builder: (context, auth, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Kasir Kita',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Hallo, ${auth.name ?? "User"}',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                );
              },
            ),
          ),
          ListTile(
            leading: const Icon(Icons.point_of_sale),
            title: const Text('Kasir'),
            onTap: () => Navigator.pushReplacementNamed(context, '/kasir'),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text('Log Selling'),
            onTap: () => Navigator.pushReplacementNamed(context, '/log'),
          ),
          ListTile(
            leading: const Icon(Icons.warehouse),
            title: const Text('Gudang'),
            onTap: () => Navigator.pushReplacementNamed(context, '/gudang'),
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart_outlined),
            title: const Text('Dashboard'),
            onTap: () => Navigator.pushReplacementNamed(context, '/dashboard'),
          ),
          ListTile(
            leading: const Icon(Icons.category_outlined),
            title: const Text('Category'),
            onTap: () => Navigator.pushReplacementNamed(context, '/category'),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Manajemen User'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              authProvider.logout();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
    );
  }
}