import 'package:flutter/material.dart';
import 'package:learn_flutter/experiment/exp3_casher/widgets/bar_chart_mounth.dart';
import 'package:provider/provider.dart';
import '../../utils/formatter.dart';
import '../routes/auth_provider.dart';
import '../routes/logselling_provider.dart';
import '../routes/targetselling_provider.dart';
import '../widgets/input_target.dart';
import '../widgets/line_chart_harian.dart';
import '../widgets/pie_chart_year.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DateTime _selectedDate = DateTime.now();
  int _currentYear = DateTime.now().year;

  void _goToPreviousDay() {
    setState(
      () => _selectedDate = _selectedDate.subtract(const Duration(days: 1)),
    );
  }

  void _goToNextDay() {
    if (_selectedDate.isBefore(DateTime.now())) {
      setState(
        () => _selectedDate = _selectedDate.add(const Duration(days: 1)),
      );
    }
  }

  void _changeYear(int yearOffset) {
    setState(() => _currentYear += yearOffset); // Fungsi navigasi tahun
  }

  void _changeMonth(DateTime newMonth) {
    setState(() => _selectedDate = newMonth);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<LogTransaksiProvider>(context, listen: false).fetchLogs();
    });
    // Untuk testing (hapus setelah data real tersedia)
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   Provider.of<LogTransaksiProvider>(context, listen: false).initDummyData();
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('Dashboard Selling')),
      drawer: _buildDrawer(context),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Consumer<LogTransaksiProvider>(
          builder: (context, logProvider, _) {
            if (logProvider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Colors.blue,
                  strokeWidth: 3,
                ),
              );
            }

            if (logProvider.logs.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Tidak ada transaksi sama sekali.',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Tambahkan transaksi untuk melihat laporan.',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              itemCount: 4, // 1. Line Chart, 2. Other charts (to be added)
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return _buildLineChartSection(context);
                  case 1:
                    return _buildMonthlyChartSection(context);
                  case 2:
                    return _buildYearlyProgressSection(context);
                  default:
                    return _buildPlaceholderForOtherCharts();
                }
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildLineChartSection(BuildContext context) {
    final logProvider = Provider.of<LogTransaksiProvider>(
      context,
      listen: true,
    );
    final salesData = logProvider.getDailySales(_selectedDate);
    final isDataAvailable = logProvider.logs.any(
      (log) =>
          log.tanggal.year == _selectedDate.year &&
          log.tanggal.month == _selectedDate.month &&
          log.tanggal.day == _selectedDate.day,
    );

    final isDailyLoading = salesData.isEmpty && isDataAvailable;
    final totalSales = salesData.fold(
      0.0,
      (sum, data) => sum + data.totalSales,
    );

    return Card(
      color: const Color.fromARGB(136, 27, 195, 233),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Date Navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: _goToPreviousDay,
                ),
                Text(
                  dateFormatter.format(_selectedDate),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed:
                      _selectedDate.isBefore(DateTime.now())
                          ? _goToNextDay
                          : null,
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Loading Indicator or Content
            if (isDailyLoading)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: FutureBuilder(
                    future: Future.delayed(const Duration(milliseconds: 300)),
                    builder:
                        (_, snapshot) =>
                            snapshot.connectionState == ConnectionState.done
                                ? const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                )
                                : const SizedBox(),
                  ),
                ),
              )
            else ...[
              // Daily Sales Summary
              Center(
                child: Text(
                  'Daily Selling Report: ${formatter.format(totalSales)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Line Chart with fixed height
              SizedBox(
                height: 300,
                child:
                    salesData.isEmpty
                        ? const Center(
                          child: Text(
                            'Tidak ada transaksi hari ini',
                            style: TextStyle(color: Colors.white70),
                          ),
                        )
                        : ChartLineDaily(salesData: salesData),
              ),
            ],
          ],
        ),
      ),
    );
  }

  //monthlychartbar
  Widget _buildMonthlyChartSection(BuildContext context) {
    final logProvider = Provider.of<LogTransaksiProvider>(
      context,
      listen: true,
    );
    final now = _selectedDate;
    final monthlyData = logProvider.getMonthlySales(now.year, now.month);

    return Card(
      color: const Color.fromARGB(136, 97, 205, 187),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed:
                      () => _changeMonth(DateTime(now.year, now.month - 1)),
                  icon: const Icon(Icons.chevron_left),
                ),
                Center(
                  child: Text(
                    'Monthly Report: ${monthlyData.first.monthLabel}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed:
                      now.month < DateTime.now().month
                          ? () =>
                              _changeMonth(DateTime(now.year, now.month + 1))
                          : null,
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),

            const SizedBox(height: 15),
            SizedBox(
              height: 300,
              child:
                  monthlyData.first.categorySales.isEmpty
                      ? const Center(child: Text('No data available'))
                      : BarChartBulanan(monthlyData: monthlyData),
            ),
          ],
        ),
      ),
    );
  }

  // dashboardscreen.dart
  Widget _buildYearlyProgressSection(BuildContext context) {
    final logProvider = Provider.of<LogTransaksiProvider>(
      context,
      listen: true,
    );
    final targetProvider = Provider.of<TargetProvider>(context, listen: true);

    // Gunakan data dummy jika tahun 2024 dipilih
    final yearlyData =
        _currentYear == 2024
            ? PieChartYearly.dummyData2024
            : logProvider.getYearlyProgress(
              _currentYear,
              targetProvider: targetProvider,
            );

    final bool hasData = yearlyData.monthlyProgress.values.any(
      (value) => value > 0,
    );

    void _showTargetInputDialog(int month) async {
      if (_currentYear == 2024) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Data 2024 adalah contoh dan tidak bisa diubah'),
          ),
        );
        return;
      }

      final currentTarget = yearlyData.monthlyTargets[month] ?? 150000000;
      final newTarget = await showDialog<double>(
        context: context,
        builder:
            (context) => TargetInputDialog(
              year: _currentYear,
              month: month,
              initialValue: currentTarget,
            ),
      );

      if (newTarget != null && newTarget != currentTarget) {
        // 1. Perbarui TargetProvider
        targetProvider.setMonthlyTarget(_currentYear, month, newTarget);

        // 2. 💡 Panggil metode baru untuk membersihkan cache LogTransaksiProvider
        Provider.of<LogTransaksiProvider>(
          context,
          listen: false,
        ).clearYearlyProgressCache(_currentYear);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Target ${month} / ${_currentYear} diperbarui'),
          ),
        );
      }
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => _changeYear(-1),
                  icon: const Icon(Icons.chevron_left),
                ),
                Text(
                  'Progress Tahunan: $_currentYear',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed:
                      _currentYear < DateTime.now().year
                          ? () => _changeYear(1)
                          : null,
                  icon: const Icon(Icons.chevron_right),
                ),
                if (_currentYear == 2024)
                  const Tooltip(
                    message: 'Data contoh tahun 2024',
                    child: Icon(Icons.info_outline, color: Colors.blue),
                  ),
              ],
            ),
            const Divider(),
            hasData
                ? PieChartYearly(
                  yearlyData: yearlyData,
                  onMonthTap:
                      _currentYear == 2024
                          ? (month) {}
                          : _showTargetInputDialog,
                )
                : const Padding(
                  padding: EdgeInsets.all(20),
                  child: Center(
                    child: Text(
                      'Belum ada data di tahun ini.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderForOtherCharts() {
    return const SizedBox(
      height: 100,
      child: Center(
        child: Text(
          'Other charts will be added here',
          style: TextStyle(color: Colors.grey),
        ),
      ),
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
              Navigator.pushReplacementNamed(context, '/users');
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
