import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/sport_record_provider.dart';
import '../../models/sport_record.dart';
import '../../widgets/shared/app_header.dart';
import '../sport/sport_record_detail_page.dart';

class SportRecordsPage extends StatelessWidget {
  const SportRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final records = context.watch<SportRecordProvider>().records;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Column(
        children: [
          const AppHeader(
            title: '我的运动记录',
            subtitle: '查看每一条运动的详细数据',
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: records.length,
              itemBuilder: (context, index) {
                final record = records[index];
                return _buildRecordCard(context, record);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordCard(BuildContext context, SportRecord record) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SportRecordDetailPage(record: record),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFF7F9FC)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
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
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    record.startTimeText,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    record.hasDistance
                        ? '${record.distanceKm.toStringAsFixed(2)} km · ${record.durationText}'
                        : '${record.durationText} · 恢复训练',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black45),
          ],
        ),
      ),
    );
  }
}
