// models/yearlyprogress_models.dart
class YearlyProgressData {
  final int year;
  final Map<int, double> monthlyProgress; // Key: bulan (1-12),
  final Map<int, double> monthlyTargets;
  
  YearlyProgressData({
    required this.year,
    required this.monthlyProgress,
    required this.monthlyTargets,
  });
  
  // Helper untuk mendapatkan total progress tahunan
  double get yearlyProgress {
    final completedMonths = monthlyProgress.values.where((p) => p > 0).length;
    if (completedMonths == 0) return 0;
    return monthlyProgress.values.reduce((a, b) => a + b) / completedMonths;
  }
}