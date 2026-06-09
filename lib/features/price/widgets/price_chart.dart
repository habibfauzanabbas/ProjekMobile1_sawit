import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PriceChart extends StatelessWidget {
  const PriceChart({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.7,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const titles = ['2021', '2022', '2023', '2024', '2025', 'Mei 2026'];
                  if (value.toInt() >= 0 && value.toInt() < titles.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        titles[value.toInt()], 
                        style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)
                      ),
                    );
                  }
                  return const Text('');
                },
                reservedSize: 30,
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 2.1),   // 2021
                FlSpot(1, 3.1),   // 2022
                FlSpot(2, 2.05),  // 2023
                FlSpot(3, 2.45),  // 2024
                FlSpot(4, 2.85),  // 2025
                FlSpot(5, 3.05),  // 2026
              ],
              isCurved: true,
              color: const Color(0xFF2E7D32),
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: const Color(0xFF2E7D32).withOpacity(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
