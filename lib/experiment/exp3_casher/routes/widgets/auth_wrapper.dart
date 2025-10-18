// lib/widgets/auth_wrapper.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../pages/auth/login_screen.dart';
import '../../pages/cashier_screen.dart';
import '../../pages/dashboard_screen.dart';
import '../auth_provider.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    
    if (authProvider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Jika belum login, tampilkan halaman login
    if (authProvider.user == null) {
      return const LoginScreen();
    }

    // Jika sudah login, arahkan ke halaman sesuai role
    if (authProvider.user!.role == 'owner') {
      return const DashboardScreen();
    } else {
      return const KasirScreen();
    }
  }
}