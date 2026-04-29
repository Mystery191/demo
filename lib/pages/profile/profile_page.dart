import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../models/monthly_stats.dart';
import '../../providers/user_profile_provider.dart';
import '../../providers/sport_record_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/shared/expandable_section_card.dart';
import '../../widgets/shared/mini_metric_card.dart';
import '../../widgets/shared/menu_item.dart';
import '../login/login_page.dart';
import '../stats/stats_history_page.dart';
import 'settings_page.dart';
import 'smart_devices_page.dart';
import 'sport_records_page.dart';
import 'diet_records_page.dart';
import 'health_report_page.dart';
import 'data_backup_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notificationEnabled = true;
  bool _drinkReminderEnabled = true;
  bool _sleepReminderEnabled = false;

  Future<void> _showEditHealthDialog() async {
    final userProvider = context.read<UserProfileProvider>();
    final current = userProvider.profile;

    final result = await showDialog<_HealthProfileResult>(
      context: context,
      barrierDismissible: true,
      builder: (_) => _HealthEditDialog(
        initialHeightCm: current.heightCm,
        initialWeightKg: current.weightKg,
        initialAge: current.age,
      ),
    );

    if (result == null || !mounted) return;

    await userProvider.updateProfile(
      current.copyWith(
        heightCm: result.heightCm,
        weightKg: result.weightKg,
        age: result.age,
      ),
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('健康档案已更新')),
    );
  }

  Future<void> _handleLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('确认退出登录'),
        content: const Text('退出后需要重新登录，确认退出吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('确认', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await context.read<AuthProvider>().logout();

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProfile = context.watch<UserProfileProvider>().profile;
    final sportProvider = context.watch<SportRecordProvider>();
    final monthStats = sportProvider.currentMonthStats();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(userProfile, monthStats),
            const SizedBox(height: 16),
            ExpandableSectionCard(
              icon: Icons.favorite_border,
              iconBgColor: const Color(0xFFFFEEF0),
              iconColor: Colors.redAccent,
              title: '健康档案',
              subtitle: '个人身体数据与健康状态',
              initiallyExpanded: true,
              onEditTap: _showEditHealthDialog,
              child: _buildHealthContent(userProfile),
            ),
            const SizedBox(height: 16),
            ExpandableSectionCard(
              icon: Icons.folder_open,
              iconBgColor: const Color(0xFFEFFAF1),
              iconColor: Colors.green,
              title: '我的数据',
              subtitle: '查看个人历史记录与分析结果',
              child: _buildMyDataContent(),
            ),
            const SizedBox(height: 16),
            ExpandableSectionCard(
              icon: Icons.workspace_premium_outlined,
              iconBgColor: const Color(0xFFFFF6E8),
              iconColor: Colors.amber,
              title: '成就与习惯',
              subtitle: '展示你的运动坚持成果',
              child: _buildAchievementContent(sportProvider),
            ),
            const SizedBox(height: 16),
            ExpandableSectionCard(
              icon: Icons.watch_outlined,
              iconBgColor: const Color(0xFFEEF4FF),
              iconColor: Colors.orange,
              title: '智能设备',
              subtitle: '已绑定 2 个设备，查看第三方同步状态',
              child: _buildSmartDevicesInline(),
            ),
            const SizedBox(height: 16),
            ExpandableSectionCard(
              icon: Icons.settings_outlined,
              iconBgColor: const Color(0xFFF1EEFF),
              iconColor: Colors.indigo,
              title: '设置',
              subtitle: '通知提醒、隐私与退出登录',
              child: _buildSettingsInline(),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(UserProfile userProfile, MonthlyStats monthStats) {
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
              Icon(Icons.person, color: Colors.white),
              SizedBox(width: 8),
              Text(
                '我的',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.14),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.18),
                    width: 2,
                  ),
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 38),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userProfile.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '坚持记录，持续进步',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        _HeaderTag(text: '等级 Lv.3'),
                        SizedBox(width: 8),
                        _HeaderTag(text: '连续打卡 12 天'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _buildHeaderMetric(
                    '本月跑步', '${monthStats.distanceKm.toStringAsFixed(1)} km'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHeaderMetric('本月达标', '${monthStats.count} 天'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHeaderMetric('当前状态', userProfile.healthStatusDisplay),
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
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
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

  Widget _buildHealthContent(UserProfile userProfile) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: MiniMetricCard(
                title: '身高',
                value: userProfile.heightCm.toStringAsFixed(0),
                unit: 'cm',
                color: Colors.blue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MiniMetricCard(
                title: '体重',
                value: userProfile.weightKg.toStringAsFixed(0),
                unit: 'kg',
                color: Colors.green,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: MiniMetricCard(
                title: '年龄',
                value: '${userProfile.age}',
                unit: '岁',
                color: Colors.orange,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MiniMetricCard(
                title: 'BMI',
                value: userProfile.bmi.toStringAsFixed(1),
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
    );
  }

  Widget _buildMyDataContent() {
    return Builder(
      builder: (context) => Column(
        children: [
          MenuItem(
            title: '我的运动记录',
            subtitle: '查看每日运动明细',
            leading: Icons.directions_run,
            leadingColor: Colors.green,
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SportRecordsPage()));
            },
          ),
          const SizedBox(height: 10),
          MenuItem(
            title: '我的饮食记录',
            subtitle: '管理每日饮食情况',
            leading: Icons.restaurant_menu,
            leadingColor: Colors.deepOrange,
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DietRecordsPage()));
            },
          ),
          const SizedBox(height: 10),
          MenuItem(
            title: '我的历史统计',
            subtitle: '按月查看运动数据',
            leading: Icons.bar_chart,
            leadingColor: Colors.blue,
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const StatsHistoryPage()));
            },
          ),
          const SizedBox(height: 10),
          MenuItem(
            title: '我的健康报告',
            subtitle: '查看健康分析结果',
            leading: Icons.description_outlined,
            leadingColor: Colors.purple,
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const HealthReportPage()));
            },
          ),
          const SizedBox(height: 10),
          MenuItem(
            title: '数据备份与恢复',
            subtitle: '本地与云端数据管理',
            leading: Icons.cloud_sync_outlined,
            leadingColor: Colors.teal,
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DataBackupPage()));
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementContent(SportRecordProvider provider) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: MiniMetricCard(
                title: '连续运动',
                value: '12',
                unit: '天',
                color: Colors.orange,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MiniMetricCard(
                title: '本月达标',
                value: '${provider.monthlyGoalDays}',
                unit: '天',
                color: Colors.green,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: MiniMetricCard(
                title: '总跑步里程',
                value: provider.totalDistanceKm.toStringAsFixed(1),
                unit: 'km',
                color: Colors.blue,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: MiniMetricCard(
                title: '获得徽章',
                value: '6',
                unit: '枚',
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
            color: Colors.orange.withOpacity(0.06),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const Icon(Icons.emoji_events, color: Colors.orange),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  provider.totalDistanceKm > 40
                      ? '最近成就：首次完成月跑步 40 km，继续保持。'
                      : '坚持运动，解锁更多成就徽章。',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSmartDevicesInline() {
    return Column(
      children: [
        _buildBoundDeviceCard(
          icon: Icons.favorite,
          iconColor: Colors.pink,
          iconBgColor: const Color(0xFFFFEEF0),
          title: 'Apple 健康',
          subtitle: '绑定账号  Mystery',
        ),
        const SizedBox(height: 10),
        _buildBoundDeviceCard(
          icon: Icons.watch,
          iconColor: const Color(0xFF1A1A1A),
          iconBgColor: const Color(0xFFF1F3F7),
          title: '佳明',
          subtitle: '绑定时间  2023.10.24 10:14',
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildServiceChip(
                  '华为运动健康', const Color(0xFFFFA133), Colors.white),
            ),
            const SizedBox(width: 8),
            Expanded(
              child:
                  _buildServiceChip('Zepp 华米', const Color(0xFF2AA7FF), Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildServiceChip(
                  '高驰', const Color(0xFFF7F1F1), Colors.black87),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildServiceChip(
                  'vivo 健康', const Color(0xFF31D6A2), Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 14),
        MenuItem(
          title: '查看全部设备与第三方服务',
          subtitle: '管理绑定与同步状态',
          leading: Icons.devices,
          leadingColor: Colors.orange,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SmartDevicesPage()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBoundDeviceCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFD),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: iconBgColor,
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: const TextStyle(fontSize: 13, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceChip(String name, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        name,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildSettingsInline() {
    return Column(
      children: [
        _buildSwitchItem(
          title: '通知提醒',
          subtitle: '接收运动完成与健康提示',
          value: _notificationEnabled,
          onChanged: (v) => setState(() => _notificationEnabled = v),
        ),
        const SizedBox(height: 10),
        _buildSwitchItem(
          title: '饮水提醒',
          subtitle: '定时提醒补充水分',
          value: _drinkReminderEnabled,
          onChanged: (v) => setState(() => _drinkReminderEnabled = v),
        ),
        const SizedBox(height: 10),
        _buildSwitchItem(
          title: '睡眠提醒',
          subtitle: '按时休息，优化恢复状态',
          value: _sleepReminderEnabled,
          onChanged: (v) => setState(() => _sleepReminderEnabled = v),
        ),
        const SizedBox(height: 12),
        MenuItem(
          title: '查看全部设置',
          subtitle: '通知、隐私、通用与账号管理',
          leading: Icons.tune,
          leadingColor: Colors.indigo,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            );
          },
        ),
        const SizedBox(height: 10),
        MenuItem(
          title: '退出登录',
          subtitle: '退出当前登录账号',
          leading: Icons.logout,
          leadingColor: Colors.redAccent,
          danger: true,
          onTap: _handleLogout,
        ),
      ],
    );
  }

  Widget _buildSwitchItem({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFD),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style:
                        const TextStyle(fontSize: 13, color: Colors.black54)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF3E6AE1),
          ),
        ],
      ),
    );
  }
}

class _HealthProfileResult {
  final double heightCm;
  final double weightKg;
  final int age;

  const _HealthProfileResult({
    required this.heightCm,
    required this.weightKg,
    required this.age,
  });
}

class _HealthEditDialog extends StatefulWidget {
  final double initialHeightCm;
  final double initialWeightKg;
  final int initialAge;

  const _HealthEditDialog({
    required this.initialHeightCm,
    required this.initialWeightKg,
    required this.initialAge,
  });

  @override
  State<_HealthEditDialog> createState() => _HealthEditDialogState();
}

class _HealthEditDialogState extends State<_HealthEditDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _heightController;
  late final TextEditingController _weightController;
  late final TextEditingController _ageController;

  @override
  void initState() {
    super.initState();
    _heightController = TextEditingController(
      text: _formatEditableNumber(widget.initialHeightCm),
    );
    _weightController = TextEditingController(
      text: _formatEditableNumber(widget.initialWeightKg),
    );
    _ageController = TextEditingController(
      text: widget.initialAge.toString(),
    );
  }

  String _formatEditableNumber(double value) {
    if (value % 1 == 0) return value.toStringAsFixed(0);
    return value.toStringAsFixed(1);
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _cancel() {
    FocusScope.of(context).unfocus();
    Navigator.of(context).pop();
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final height = double.parse(_heightController.text.trim());
    final weight = double.parse(_weightController.text.trim());
    final age = int.parse(_ageController.text.trim());

    Navigator.of(context).pop(
      _HealthProfileResult(heightCm: height, weightKg: weight, age: age),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('编辑健康档案'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _heightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                ],
                decoration: const InputDecoration(
                  labelText: '身高',
                  hintText: '请输入身高',
                  suffixText: 'cm',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  final height = double.tryParse(text);
                  if (height == null) return '请输入身高';
                  if (height < 50 || height > 250) return '身高范围应为 50 - 250 cm';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _weightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                ],
                decoration: const InputDecoration(
                  labelText: '体重',
                  hintText: '请输入体重',
                  suffixText: 'kg',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  final weight = double.tryParse(text);
                  if (weight == null) return '请输入体重';
                  if (weight < 10 || weight > 300) return '体重范围应为 10 - 300 kg';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: '年龄',
                  hintText: '请输入年龄',
                  suffixText: '岁',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  final age = int.tryParse(text);
                  if (age == null) return '请输入年龄';
                  if (age < 1 || age > 120) return '年龄范围应为 1 - 120 岁';
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _cancel, child: const Text('取消')),
        ElevatedButton(onPressed: _save, child: const Text('保存')),
      ],
    );
  }
}

class _HeaderTag extends StatelessWidget {
  final String text;
  const _HeaderTag({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
