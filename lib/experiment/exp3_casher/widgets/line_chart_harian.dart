import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/salesdata_models.dart';

class ChartLineDaily extends StatelessWidget {
  final List<SalesData> salesData;
  final Color lineColor;

  const ChartLineDaily({
    super.key,
    required this.salesData,
    this.lineColor = Colors.greenAccent,
  });

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: true),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          // leftTitles: AxisTitles(
          //   sideTitles: SideTitles(
          //     showTitles: true,
          //     getTitlesWidget: (value, _) =>
          //         Text('${(value / 1e6).toStringAsFixed(1)} Jt',
          //           style: TextStyle(
          //             color: Colors.amberAccent,
          //           ),
          //         ),
          //     interval: 1e6, // Setiap 1 juta
          //   ),
          // ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) {
                final closestData = salesData.firstWhere(
                  (data) => (data.date.hour + data.date.minute / 60) == value,
                  orElse:
                      () => salesData.first, // Fallback jika tidak ditemukan
                );

                final hour = closestData.date.hour;
                final minute = closestData.date.minute;

                if (salesData.any(
                  (data) => (data.date.hour + data.date.minute / 60) == value,
                )) {
                  return Text(
                    '$hour:${minute.toString().padLeft(2, '0')}',
                    style: const TextStyle(color: Colors.white70),
                  );
                }
                // Jika tidak cocok, kembalikan widget kosong agar tidak ada label berlebih
                return const SizedBox();
              },
            ),
          ),

          //tampilan grafik per menit di sumbu x atau bagian bawah
          // bottomTitles: AxisTitles(
          //   sideTitles: SideTitles(
          //     showTitles: true,
          //     getTitlesWidget: (value, _) {
          //       final hour = value.toInt();
          //       return
          //       Text(hour % 3 == 0 ? '${hour}:00' : '',
          //         style: TextStyle(
          //           color: Colors.white70,
          //         ),
          //       ); // Tampilkan setiap 3 jam
          //     },
          //   ),
          // ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots:
                salesData.map((data) {
                  return FlSpot(
                    data.date.hour + (data.date.minute / 60),
                    data.totalSales,
                  );
                }).toList(),
            isCurved: true,
            color: lineColor,
            barWidth: 3,
            dotData: FlDotData(
              getDotPainter:
                  (spot, percent, barData, index) =>
                      FlDotCirclePainter(radius: 4, color: Colors.white),
            ),
            belowBarData: BarAreaData(show: false),
            showingIndicators: salesData.asMap().keys.toList(),
          ),
        ],
        minY: 0,
        maxY:
            salesData.isNotEmpty
                ? (salesData
                            .map((e) => e.totalSales)
                            .reduce((a, b) => a > b ? a : b) *
                        1.2)
                    .clamp(500000, double.infinity)
                : 500000, //max data 500k yang ditampilkan
      ),
    );
  }
}
