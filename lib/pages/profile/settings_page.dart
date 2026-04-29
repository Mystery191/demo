import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/shared/app_header.dart';
import '../../widgets/shared/section_card.dart';
import '../../widgets/shared/menu_item.dart';
import '../login/login_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notificationEnabled = true;
  bool drinkReminderEnabled = true;
  bool sleepReminderEnabled = false;
  bool darkModeEnabled = false;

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
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AppHeader(
              title: '设置',
              subtitle: '通知、隐私与账号管理',
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.notifications_none,
              iconBgColor: const Color(0xFFEEF4FF),
              iconColor: const Color(0xFF3E6AE1),
              title: '提醒设置',
              subtitle: '健康与日常提醒管理',
              child: Column(
                children: [
                  _buildSwitchItem(
                    title: '通知提醒',
                    subtitle: '接收运动完成与健康提示',
                    value: notificationEnabled,
                    onChanged: (v) => setState(() => notificationEnabled = v),
                  ),
                  const SizedBox(height: 10),
                  _buildSwitchItem(
                    title: '饮水提醒',
                    subtitle: '定时提醒补充水分',
                    value: drinkReminderEnabled,
                    onChanged: (v) => setState(() => drinkReminderEnabled = v),
                  ),
                  const SizedBox(height: 10),
                  _buildSwitchItem(
                    title: '睡眠提醒',
                    subtitle: '按时休息，优化恢复状态',
                    value: sleepReminderEnabled,
                    onChanged: (v) => setState(() => sleepReminderEnabled = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.lock_outline,
              iconBgColor: const Color(0xFFFFF6E8),
              iconColor: Colors.amber,
              title: '隐私与安全',
              subtitle: '授权说明与数据保护',
              child: Column(
                children: [
                  MenuItem(
                    title: '隐私与数据安全',
                    subtitle: '查看隐私说明与数据保护策略',
                    leading: Icons.shield_outlined,
                    leadingColor: Colors.indigo,
                  ),
                  const SizedBox(height: 10),
                  MenuItem(
                    title: '授权管理',
                    subtitle: '管理第三方平台授权状态',
                    leading: Icons.admin_panel_settings_outlined,
                    leadingColor: Colors.teal,
                  ),
                  const SizedBox(height: 10),
                  MenuItem(
                    title: '数据备份与恢复',
                    subtitle: '本地与云端数据同步管理',
                    leading: Icons.cloud_sync_outlined,
                    leadingColor: Colors.blue,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.tune,
              iconBgColor: const Color(0xFFF1EEFF),
              iconColor: Colors.indigo,
              title: '通用设置',
              subtitle: '应用基础功能设置',
              child: Column(
                children: [
                  _buildSwitchItem(
                    title: '深色模式',
                    subtitle: '切换应用显示主题',
                    value: darkModeEnabled,
                    onChanged: (v) => setState(() => darkModeEnabled = v),
                  ),
                  const SizedBox(height: 10),
                  MenuItem(
                    title: '关于应用',
                    subtitle: '版本信息与开发说明',
                    leading: Icons.info_outline,
                    leadingColor: Colors.grey,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SectionCard(
              icon: Icons.account_circle_outlined,
              iconBgColor: const Color(0xFFFFEEF0),
              iconColor: Colors.redAccent,
              title: '账号',
              subtitle: '登录状态与退出操作',
              child: MenuItem(
                title: '退出登录',
                subtitle: '退出当前登录账号',
                leading: Icons.logout,
                leadingColor: Colors.redAccent,
                danger: true,
                onTap: _handleLogout,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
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
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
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
