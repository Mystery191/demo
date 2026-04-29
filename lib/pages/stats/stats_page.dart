import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/sport_record.dart';
import '../../providers/sport_record_provider.dart';
import '../../widgets/shared/mini_metric_card.dart';
import '../sport/sport_record_detail_page.dart';
import 'stats_history_page.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SportRecordProvider>();
    final monthStats = provider.currentMonthStats();
    final recent = provider.recentRecord;
    final now = DateTime.now();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTopStatsPanel(context, provider, monthStats, recent),
            const SizedBox(height: 16),
            _buildSummaryCard(monthStats, now),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  String _recentDateText(SportRecord? record) {
    if (record == null) return '暂无活动';
    final dt = record.startTime;
    return '${dt.year}/${dt.month}/${dt.day} ${_weekdayText(dt.weekday)}';
  }

  String _weekdayText(int weekday) {
    switch (weekday) {
      case 1:
        return '周一';
      case 2:
        return '周二';
      case 3:
        return '周三';
      case 4:
        return '周四';
      case 5:
        return '周五';
      case 6:
        return '周六';
      case 7:
        return '周日';
      default:
        return '';
    }
  }

  Widget _buildTopStatsPanel(BuildContext context, SportRecordProvider provider,
      dynamic monthStats, SportRecord? recent) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
      decoration: const BoxDecoration(
        color: Color(0xFF062B63),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.bar_chart, color: Colors.white),
              SizedBox(width: 8),
              Text(
                '运动统计',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildSideMetric(
                  value: '${monthStats.count}',
                  label: '活动次数',
                ),
              ),
              _buildCenterCircle(context, monthStats),
              Expanded(
                child: _buildSideMetric(
                  value: '${monthStats.durationMinutes}',
                  label: '总时长(分钟)',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(color: Colors.white24, height: 1),
          const SizedBox(height: 20),
          Center(
            child: Text(
              '最近活动 ${_recentDateText(recent)}',
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ),
          const SizedBox(height: 18),
          if (recent != null)
            InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SportRecordDetailPage(record: recent),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _BottomMetric(
                      value: recent.hasDistance
                          ? recent.distanceKm.toStringAsFixed(2)
                          : '--',
                      label: '距离(km)',
                    ),
                    _BottomMetric(
                      value: recent.durationText,
                      label: '时间',
                    ),
                    _BottomMetric(
                      value: recent.avgPaceText,
                      label: '平均配速',
                    ),
                  ],
                ),
              ),
            )
          else
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _BottomMetric(value: '--', label: '距离(km)'),
                _BottomMetric(value: '--', label: '时间'),
                _BottomMetric(value: '--', label: '平均配速'),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildCenterCircle(BuildContext context, dynamic monthStats) {
    final now = DateTime.now();
    return Container(
      width: 210,
      height: 210,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.16),
                  blurRadius: 26,
                  spreadRadius: 10,
                ),
              ],
            ),
          ),
          Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFFF7A1A),
                width: 6,
              ),
            ),
          ),
          Container(
            width: 174,
            height: 174,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0x66FF9A4D),
                width: 5,
              ),
            ),
          ),
          Container(
            width: 152,
            height: 152,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [Color(0xFF46536E), Color(0xFF2D3850)],
                center: Alignment(-0.1, -0.2),
                radius: 0.95,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.18),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const StatsHistoryPage(),
                  ),
                );
              },
              child: Container(
                width: 132,
                height: 132,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(66),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${now.month}月',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        monthStats.distanceKm.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        '累计距离(km)',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSideMetric({required String value, required String label}) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 15),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(dynamic monthStats, DateTime now) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFFFF), Color(0xFFF7F9FC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF4FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.insights, color: Color(0xFF3E6AE1)),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '本月总结',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '你的本月运动概览',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: MiniMetricCard(
                  title: '累计跑步',
                  value: monthStats.distanceKm.toStringAsFixed(1),
                  unit: 'km',
                  color: Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '运动次数',
                  value: '${monthStats.count}',
                  unit: '次',
                  color: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: MiniMetricCard(
                  title: '总时长',
                  value: '${monthStats.durationMinutes}',
                  unit: '分钟',
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '最长距离',
                  value: monthStats.maxDistance.toStringAsFixed(1),
                  unit: 'km',
                  color: Colors.purple,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BottomMetric extends StatelessWidget {
  final String value;
  final String label;

  const _BottomMetric({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ],
    );
  }
}
