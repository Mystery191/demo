import 'package:flutter/material.dart';
import '../../widgets/shared/app_header.dart';
import '../../widgets/shared/section_card.dart';
import '../../widgets/shared/mini_metric_card.dart';

class DataBackupPage extends StatelessWidget {
  const DataBackupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppHeader(
              title: '数据备份与恢复',
              subtitle: '本地与云端数据管理',
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.cloud_outlined,
              iconBgColor: const Color(0xFFEFF7FF),
              iconColor: Colors.blue,
              title: '同步状态',
              subtitle: '当前数据同步情况',
              child: Row(
                children: [
                  Expanded(
                    child: MiniMetricCard(
                      title: '本地记录',
                      value: '128 条',
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MiniMetricCard(
                      title: '云端状态',
                      value: '已同步',
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.swap_horiz,
              iconBgColor: const Color(0xFFEEF4FF),
              iconColor: const Color(0xFF3E6AE1),
              title: '数据操作',
              subtitle: '备份、恢复与导出',
              child: Column(
                children: [
                  _buildActionButton('立即备份到云端', Colors.blue),
                  const SizedBox(height: 10),
                  _buildActionButton('从云端恢复数据', Colors.green),
                  const SizedBox(height: 10),
                  _buildActionButton('导出本地数据', Colors.orange),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.info_outline,
              iconBgColor: const Color(0xFFFFF6E8),
              iconColor: Colors.amber,
              title: '说明',
              subtitle: '备份与恢复注意事项',
              child: const Column(
                children: [
                  _HintText('建议在切换设备前先执行一次云端备份。'),
                  SizedBox(height: 8),
                  _HintText('恢复数据会覆盖当前本地部分记录，请谨慎操作。'),
                  SizedBox(height: 8),
                  _HintText('后续可接入真实后端实现自动同步。'),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String text, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}

class _HintText extends StatelessWidget {
  final String text;
  const _HintText(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.info_outline, size: 18, color: Colors.indigo),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
