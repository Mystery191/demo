import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_profile_provider.dart';
import '../../providers/sport_record_provider.dart';
import '../../widgets/shared/app_header.dart';
import '../../widgets/shared/section_card.dart';
import '../../widgets/shared/mini_metric_card.dart';

class HealthReportPage extends StatelessWidget {
  const HealthReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfile = context.watch<UserProfileProvider>().profile;
    final sportProvider = context.watch<SportRecordProvider>();

    final weekCount = sportProvider.monthlyGoalDays;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppHeader(
              title: '我的健康报告',
              subtitle: '查看健康分析结果',
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.monitor_weight_outlined,
              iconBgColor: const Color(0xFFEEF4FF),
              iconColor: const Color(0xFF3E6AE1),
              title: '身体状态',
              subtitle: '基于身高体重的评估结果',
              child: Row(
                children: [
                  Expanded(
                    child: MiniMetricCard(
                      title: 'BMI',
                      value: userProfile.bmi.toStringAsFixed(1),
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MiniMetricCard(
                      title: '状态',
                      value: userProfile.bmiCategory,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.directions_run,
              iconBgColor: const Color(0xFFEFFAF1),
              iconColor: Colors.green,
              title: '本周运动分析',
              subtitle: '根据近期运动数据生成',
              child: Column(
                children: [
                  _ReportText('本周累计运动 $weekCount 次，整体运动频率较稳定。'),
                  const SizedBox(height: 8),
                  const _ReportText('有氧运动占比较高，建议增加 1-2 次力量训练。'),
                  const SizedBox(height: 8),
                  _ReportText(
                    sportProvider.totalDurationMinutes > 200
                        ? '最近训练强度较高，可安排适度恢复。'
                        : '可适当提升运动强度，逐步增加有氧训练量。',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.restaurant_menu,
              iconBgColor: const Color(0xFFFFF1E8),
              iconColor: Colors.deepOrange,
              title: '饮食建议',
              subtitle: '根据运动量给出营养建议',
              child: Column(
                children: [
                  const _ReportText('蛋白质摄入较为均衡，可继续保持。'),
                  const SizedBox(height: 8),
                  const _ReportText('建议减少高糖零食摄入，控制额外热量。'),
                  const SizedBox(height: 8),
                  _ReportText(
                    userProfile.bmi < 24
                        ? '每日饮水建议维持在 2000ml 左右。'
                        : '每日饮水建议增加到 2500ml 以上，配合有氧运动。',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _ReportText extends StatelessWidget {
  final String text;
  const _ReportText(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check_circle, size: 18, color: Colors.teal),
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
