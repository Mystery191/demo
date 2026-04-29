import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/sport_record.dart';
import '../../providers/user_profile_provider.dart';
import '../../providers/sport_record_provider.dart';
import '../../widgets/shared/section_card.dart';
import '../../widgets/shared/mini_metric_card.dart';

class RecommendPage extends StatelessWidget {
  const RecommendPage({super.key});

  Map<String, String> _tomorrowPlan(List<SportRecord> recent) {
    if (recent.isEmpty) {
      return {
        'title': '激活训练日',
        'type': '快走 + 核心训练',
        'duration': '25 分钟',
        'detail': '暂无近期运动记录，建议从低门槛训练开始，逐步建立规律运动节奏。',
      };
    }

    final totalDuration = recent.fold<int>(0, (sum, r) => sum + r.duration.inMinutes);
    final avgDuration = totalDuration / recent.length;
    final lastDistance = recent.first.distanceKm;

    if (lastDistance >= 5 && avgDuration >= 35) {
      return {
        'title': '恢复训练日',
        'type': '轻松步行 + 拉伸',
        'duration': '30 分钟',
        'detail': '你最近几天运动强度偏高，明天建议降低强度，帮助身体恢复，减少疲劳堆积。',
      };
    } else if (avgDuration >= 25) {
      return {
        'title': '持续提升日',
        'type': '慢跑训练',
        'duration': '35 分钟',
        'detail': '你最近运动状态稳定，明天适合安排一次中等强度慢跑，继续提升耐力。',
      };
    } else {
      return {
        'title': '激活训练日',
        'type': '快走 + 核心训练',
        'duration': '25 分钟',
        'detail': '最近运动量偏少，明天建议从低门槛训练开始，逐步建立规律运动节奏。',
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProfile = context.watch<UserProfileProvider>().profile;
    final sportProvider = context.watch<SportRecordProvider>();
    final recentRecords = sportProvider.recentRecords.take(3).toList();
    final plan = _tomorrowPlan(recentRecords);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(userProfile, plan),
            const SizedBox(height: 16),
            _buildDietCard(),
            const SizedBox(height: 16),
            _buildBmiCard(userProfile),
            const SizedBox(height: 16),
            _buildTomorrowExerciseCard(plan, recentRecords),
            const SizedBox(height: 16),
            _buildRecoveryCard(),
            const SizedBox(height: 16),
            _buildSleepWaterCard(),
            const SizedBox(height: 16),
            _buildWeeklyReminderCard(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(dynamic userProfile, Map<String, String> plan) {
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
              Icon(Icons.restaurant_menu, color: Colors.white),
              SizedBox(width: 8),
              Text(
                '健康推荐',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            '根据你的运动与健康数据',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 6),
          const Text(
            '为你生成今日健康建议',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _buildHeaderMetric('BMI', userProfile.bmi.toStringAsFixed(1)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHeaderMetric('状态', userProfile.bmiCategory),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHeaderMetric('明日训练', plan['type']!),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderMetric(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 6),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDietCard() {
    return SectionCard(
      icon: Icons.lunch_dining,
      iconBgColor: const Color(0xFFFFF1E8),
      iconColor: Colors.deepOrange,
      title: '今日饮食建议',
      subtitle: '根据今日运动量推荐摄入',
      child: Column(
        children: [
          _buildAdviceRow('早餐', '全麦面包 + 鸡蛋 + 牛奶', Colors.orange),
          const SizedBox(height: 10),
          _buildAdviceRow('午餐', '米饭 + 鸡胸肉 + 西兰花', Colors.green),
          const SizedBox(height: 10),
          _buildAdviceRow('晚餐', '杂粮粥 + 清蒸鱼 + 时蔬', Colors.blue),
        ],
      ),
    );
  }

  Widget _buildBmiCard(dynamic userProfile) {
    return SectionCard(
      icon: Icons.monitor_weight_outlined,
      iconBgColor: const Color(0xFFEEF4FF),
      iconColor: const Color(0xFF3E6AE1),
      title: 'BMI 健康评估',
      subtitle: '根据身高体重给出体型建议',
      child: Column(
        children: [
          Row(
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
                  color: Colors.purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.06),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              userProfile.bmiSuggestion,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTomorrowExerciseCard(
      Map<String, String> plan, List<SportRecord> recent) {
    return SectionCard(
      icon: Icons.directions_run,
      iconBgColor: const Color(0xFFEFFAF1),
      iconColor: Colors.green,
      title: '明天运动推荐',
      subtitle: '根据前几天运动情况自动生成',
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: MiniMetricCard(
                  title: '推荐主题',
                  value: plan['title']!,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniMetricCard(
                  title: '建议时长',
                  value: plan['duration']!,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.06),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '推荐项目：${plan['type']}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  plan['detail']!,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (recent.isNotEmpty) _buildRecentExercisePreview(recent),
        ],
      ),
    );
  }

  Widget _buildRecentExercisePreview(List<SportRecord> records) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFD),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '近 ${records.length} 天运动记录',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...records.map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${r.startTime.month}/${r.startTime.day}  ${r.sportLabel}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  Text(
                    '${r.duration.inMinutes} 分钟',
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecoveryCard() {
    return SectionCard(
      icon: Icons.local_drink_outlined,
      iconBgColor: const Color(0xFFFFF6E8),
      iconColor: Colors.amber.shade700,
      title: '运动后补给建议',
      subtitle: '帮助恢复体能与肌肉状态',
      child: Column(
        children: [
          _buildAdviceRow('补水', '运动后 30 分钟内补充 300-500ml 水分', Colors.cyan),
          const SizedBox(height: 10),
          _buildAdviceRow('蛋白质', '可选择牛奶、鸡蛋、酸奶补充蛋白', Colors.deepPurple),
          const SizedBox(height: 10),
          _buildAdviceRow('碳水', '适量补充香蕉、全麦面包恢复能量', Colors.deepOrange),
        ],
      ),
    );
  }

  Widget _buildSleepWaterCard() {
    return SectionCard(
      icon: Icons.nightlight_round,
      iconBgColor: const Color(0xFFF1EEFF),
      iconColor: Colors.indigo,
      title: '睡眠与饮水建议',
      subtitle: '提升恢复效率与身体状态',
      child: Row(
        children: [
          Expanded(
            child: MiniMetricCard(
              title: '建议睡眠',
              value: '7.5-8小时',
              color: Colors.indigo,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: MiniMetricCard(
              title: '建议饮水',
              value: '2000 ml',
              color: Colors.cyan,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyReminderCard() {
    return SectionCard(
      icon: Icons.event_note,
      iconBgColor: const Color(0xFFEEF7FF),
      iconColor: Colors.teal,
      title: '一周健康提醒',
      subtitle: '帮助你保持规律习惯',
      child: Column(
        children: [
          _buildReminderItem('周一到周五尽量保持固定运动时间'),
          _buildReminderItem('连续高强度运动后安排 1 天恢复训练'),
          _buildReminderItem('每天至少饮水 6-8 杯，避免熬夜'),
          _buildReminderItem('每周记录体重、步数与运动时长变化'),
        ],
      ),
    );
  }

  Widget _buildAdviceRow(String title, String content, Color dotColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFD),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 10,
            height: 10,
            margin: const EdgeInsets.only(top: 5),
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 14, color: Colors.black87, height: 1.5,
                ),
                children: [
                  TextSpan(
                    text: '$title：',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: content),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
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
      ),
    );
  }
}
