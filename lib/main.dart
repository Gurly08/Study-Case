// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'experiment/exp3_casher/models/auth_model.dart';
import 'experiment/exp3_casher/pages/cashier_screen.dart';
import 'experiment/exp3_casher/pages/category_screen.dart';
import 'experiment/exp3_casher/pages/dashboard_screen.dart';
import 'experiment/exp3_casher/pages/gudang_screen.dart';
import 'experiment/exp3_casher/pages/log_selling.dart';
import 'experiment/exp3_casher/pages/user_screen.dart';
import 'experiment/exp3_casher/routes/auth_provider.dart';
import 'experiment/exp3_casher/routes/cashier_provider.dart';
import 'experiment/exp3_casher/routes/category_provider.dart';
import 'experiment/exp3_casher/routes/logselling_provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'experiment/exp3_casher/routes/targetselling_provider.dart';
import 'experiment/exp3_casher/routes/usermanage_provider.dart';
import 'experiment/exp3_casher/routes/widgets/auth_wrapper.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(UserAdapter()); // Tambahkan adapter untuk model User
  await initializeDateFormatting('id_ID', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..init()),
        ChangeNotifierProvider(create: (_) => UserManageProvider()..init()),
        ChangeNotifierProvider(create: (_) => KasirProvider()),
        ChangeNotifierProvider(create: (_) => LogTransaksiProvider()),
        ChangeNotifierProvider(create: (_) => TargetProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Kasir App',
        home: const AuthWrapper(),
        routes: {
          '/kasir': (_) => const KasirScreen(),
          '/log': (_) => const LogSellingScreen(),
          '/gudang': (_) => const GudangScreen(),
          '/dashboard': (_) => const DashboardScreen(),
          '/category': (_) => const CategoryScreen(),
          '/users': (_) => const UserManagementScreen(),
        },
      ),
    );
  }
}