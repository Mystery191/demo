import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MetricLineChart extends StatelessWidget {
  final List<double> values;
  final Color color;
  final String unit;
  final bool curved;
  final bool showDecimalYAxis;

  const MetricLineChart({
    super.key,
    required this.values,
    required this.color,
    required this.unit,
    required this.curved,
    required this.showDecimalYAxis,
  });

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) {
      return const Center(
        child: Text('暂无数据', style: TextStyle(color: Colors.black45)),
      );
    }

    final double minValue = values.reduce((a, b) => a < b ? a : b);
    final double maxValue = values.reduce((a, b) => a > b ? a : b);

    double padding = (maxValue - minValue) * 0.15;
    if (padding < 1.0) {
      padding = showDecimalYAxis ? 0.5 : 3.0;
    }

    final double minY = math.max(0.0, minValue - padding);
    final double maxY = (maxValue + padding);
    final double yRange = maxY - minY;
    final double yInterval = yRange <= 0 ? 1.0 : yRange / 4.0;

    final List<FlSpot> spots = List.generate(
      values.length,
      (index) => FlSpot(index.toDouble(), values[index]),
    );

    return LineChart(
      LineChartData(
        minX: 0.0,
        maxX: (values.length - 1).toDouble(),
        minY: minY,
        maxY: maxY,
        backgroundColor: Colors.transparent,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: yInterval,
          verticalInterval: _bottomInterval(values.length),
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.black.withOpacity(0.08),
            strokeWidth: 1,
          ),
          getDrawingVerticalLine: (value) => FlLine(
            color: Colors.black.withOpacity(0.05),
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border(
            left: BorderSide(
              color: Colors.black.withOpacity(0.20),
              width: 1,
            ),
            bottom: BorderSide(
              color: Colors.black.withOpacity(0.20),
              width: 1,
            ),
            top: BorderSide.none,
            right: BorderSide.none,
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            axisNameWidget: const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text(
                '分钟',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: _bottomInterval(values.length),
              getTitlesWidget: (value, meta) {
                final int intValue = value.round();
                if (intValue < 0 || intValue >= values.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    '$intValue',
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            axisNameWidget: Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Text(
                unit,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 42,
              interval: yInterval,
              getTitlesWidget: (value, meta) {
                return Text(
                  showDecimalYAxis
                      ? value.toStringAsFixed(1)
                      : value.toStringAsFixed(0),
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                );
              },
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          handleBuiltInTouches: true,
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                return LineTooltipItem(
                  '第 ${spot.x.toInt()} 分钟\n${spot.y.toStringAsFixed(showDecimalYAxis ? 1 : 0)} $unit',
                  TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                );
              }).toList();
            },
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: curved,
            color: color,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(show: values.length <= 15),
            belowBarData: BarAreaData(
              show: true,
              color: color.withOpacity(0.12),
            ),
          ),
        ],
      ),
    );
  }

  double _bottomInterval(int length) {
    if (length <= 6) return 1.0;
    if (length <= 12) return 2.0;
    if (length <= 24) return 4.0;
    if (length <= 40) return 5.0;
    return 10.0;
  }
}
