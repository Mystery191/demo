import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/sport_record.dart';
import '../../providers/sport_record_provider.dart';
import '../../widgets/shared/app_header.dart';
import '../../widgets/shared/mini_metric_card.dart';
import '../sport/sport_record_detail_page.dart';

class StatsHistoryPage extends StatefulWidget {
  const StatsHistoryPage({super.key});

  @override
  State<StatsHistoryPage> createState() => _StatsHistoryPageState();
}

class _StatsHistoryPageState extends State<StatsHistoryPage> {
  final Set<int> _expandedYears = {2026};
  final Set<String> _expandedMonths = {'2026-2'};

  List<SportRecord> _records(SportRecordProvider provider) {
    final list = provider.records.toList();
    list.sort((a, b) => b.startTime.compareTo(a.startTime));
    return list;
  }

  List<int> _years(SportRecordProvider provider) {
    final years = provider.records.map((e) => e.startTime.year).toSet().toList();
    years.sort((a, b) => b.compareTo(a));
    if (years.isEmpty) years.add(DateTime.now().year);
    return years;
  }

  void _toggleYear(int year) {
    setState(() {
      if (_expandedYears.contains(year)) {
        _expandedYears.remove(year);
      } else {
        _expandedYears.add(year);
      }
    });
  }

  void _toggleMonth(int year, int month) {
    final key = '$year-$month';
    setState(() {
      if (_expandedMonths.contains(key)) {
        _expandedMonths.remove(key);
      } else {
        _expandedMonths.add(key);
      }
    });
  }

  List<SportRecord> _recordsOfYear(List<SportRecord> records, int year) {
    return records.where((e) => e.startTime.year == year).toList();
  }

  List<SportRecord> _recordsOfMonth(List<SportRecord> records, int year, int month) {
    return records.where((e) {
      return e.startTime.year == year && e.startTime.month == month;
    }).toList();
  }

  List<int> _monthsOfYear(List<SportRecord> records, int year) {
    final months = _recordsOfYear(records, year)
        .map((e) => e.startTime.month)
        .toSet()
        .toList();
    months.sort((a, b) => b.compareTo(a));
    return months;
  }

  String _formatMonthDuration(List<SportRecord> records) {
    final totalMinutes = records.fold<int>(0, (sum, item) => sum + item.duration.inMinutes);
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    if (hours > 0) {
      return '$hours小时${minutes.toString().padLeft(2, '0')}分';
    }
    return '$minutes分钟';
  }

  double _formatMonthDistance(List<SportRecord> records) {
    return records.fold<double>(0, (sum, item) => sum + item.distanceKm);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SportRecordProvider>();
    final allRecords = _records(provider);
    final years = _years(provider);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Column(
        children: [
          const AppHeader(
            title: '历史统计',
            subtitle: '按年份和月份查看运动活动',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                _buildSummaryCard(provider),
                const SizedBox(height: 16),
                ...years.map((year) => _buildYearSection(context, year, allRecords)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(SportRecordProvider provider) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFFFF), Color(0xFFF7F9FC)],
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
      child: Row(
        children: [
          Expanded(
            child: MiniMetricCard(
              title: '总次数',
              value: '${provider.totalCount}',
              unit: '次',
              color: Colors.blue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: MiniMetricCard(
              title: '总时长',
              value: '${provider.totalDurationMinutes ~/ 60}',
              unit: '小时',
              color: Colors.green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: MiniMetricCard(
              title: '总消耗',
              value: '${provider.totalCaloriesBurned}',
              unit: 'kcal',
              color: Colors.orange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildYearSection(BuildContext context, int year, List<SportRecord> allRecords) {
    final expanded = _expandedYears.contains(year);
    final months = _monthsOfYear(allRecords, year);

    return Container(
      margin: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => _toggleYear(year),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
              child: Row(
                children: [
                  Text(
                    '$year',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF062B63),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    expanded ? Icons.expand_less : Icons.expand_more,
                    color: const Color(0xFF062B63),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 8),
          if (expanded)
            if (months.isEmpty)
              Container(
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Text(
                  '该年份暂无运动活动',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              )
            else
              ...months.map((month) => _buildMonthSection(context, year, month, allRecords)),
        ],
      ),
    );
  }

  Widget _buildMonthSection(BuildContext context, int year, int month, List<SportRecord> allRecords) {
    final records = _recordsOfMonth(allRecords, year, month);
    final monthKey = '$year-$month';
    final expanded = _expandedMonths.contains(monthKey);
    final totalDistance = _formatMonthDistance(records);

    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _toggleMonth(year, month),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          '$month月',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          expanded ? Icons.expand_less : Icons.expand_more,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${records.length} 条活动',
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _formatMonthDuration(records),
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${totalDistance.toStringAsFixed(2)} km',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF062B63),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (expanded)
            Container(
              margin: const EdgeInsets.only(top: 10),
              child: Column(
                children: records.map((record) => _buildActivityCard(context, record)).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActivityCard(BuildContext context, SportRecord record) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SportRecordDetailPage(record: record),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFF7F9FC)],
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: record.color.withOpacity(0.12),
              child: Icon(record.icon, color: record.color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    record.title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    record.startTimeText,
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    record.hasDistance
                        ? '${record.distanceKm.toStringAsFixed(2)} km · ${record.durationText} · 配速 ${record.avgPaceText}'
                        : '${record.durationText} · 恢复训练',
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Colors.black45),
          ],
        ),
      ),
    );
  }
}
