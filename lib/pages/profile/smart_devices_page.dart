import 'package:flutter/material.dart';

class SmartDevicesPage extends StatelessWidget {
  const SmartDevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 56, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(context),
              const SizedBox(height: 28),
              const Text(
                '已绑定的设备',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 14),
              _buildBoundDeviceCard(
                iconBg: const Color(0xFFFFEEF0),
                icon: Icons.favorite,
                iconColor: Colors.pink,
                title: 'Apple 健康',
                subtitle: '绑定账号  Mystery',
              ),
              const SizedBox(height: 12),
              _buildBoundDeviceCard(
                iconBg: const Color(0xFFF1F3F7),
                customLabel: 'GARMIN',
                title: '佳明',
                subtitle: '绑定时间  2023.10.24 10:14',
              ),
              const SizedBox(height: 28),
              const Text(
                '第三方应用与服务',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 14),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.9,
                children: const [
                  _DeviceServiceCard(
                    title: '华为运动健康',
                    logoText: 'H',
                    logoBg: Color(0xFFFFA133),
                  ),
                  _DeviceServiceCard(
                    title: '佳明海外',
                    logoText: 'GARMIN',
                    logoBg: Color(0xFFEFF2F7),
                    darkText: true,
                  ),
                  _DeviceServiceCard(
                    title: '高驰',
                    logoText: 'COROS',
                    logoBg: Color(0xFFF7F1F1),
                    darkText: true,
                  ),
                  _DeviceServiceCard(
                    title: 'Zepp 华米',
                    logoText: 'Σ',
                    logoBg: Color(0xFF2AA7FF),
                  ),
                  _DeviceServiceCard(
                    title: 'SuuntoZH',
                    logoText: '▲',
                    logoBg: Color(0xFF222222),
                  ),
                  _DeviceServiceCard(
                    title: '欢太健康',
                    logoText: '❤',
                    logoBg: Color(0xFFEFF4FF),
                    darkText: true,
                  ),
                  _DeviceServiceCard(
                    title: 'vivo 健康',
                    logoText: 'v',
                    logoBg: Color(0xFF31D6A2),
                  ),
                  _DeviceServiceCard(
                    title: '荣耀运动健康',
                    logoText: 'O',
                    logoBg: Color(0xFFFFA133),
                  ),
                  _DeviceServiceCard(
                    title: '宜准',
                    logoText: 'EZON',
                    logoBg: Color(0xFFF7F7F7),
                    darkText: true,
                  ),
                  _DeviceServiceCard(
                    title: '如骏运动',
                    logoText: 'R',
                    logoBg: Color(0xFFFF642A),
                  ),
                  _DeviceServiceCard(
                    title: '腕宝',
                    logoText: 'ctoc',
                    logoBg: Color(0xFFFFA133),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(27),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 22,
                color: Colors.black87,
              ),
            ),
          ),
        ),
        const Text(
          '智能设备',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildBoundDeviceCard({
    required Color iconBg,
    IconData? icon,
    Color iconColor = Colors.black87,
    String? customLabel,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: customLabel != null
                ? Text(
                    customLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  )
                : Icon(icon, color: iconColor, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DeviceServiceCard extends StatelessWidget {
  final String title;
  final String logoText;
  final Color logoBg;
  final bool darkText;

  const _DeviceServiceCard({
    required this.title,
    required this.logoText,
    required this.logoBg,
    this.darkText = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool lightLogo = logoBg.computeLuminance() > 0.7;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: logoBg,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              logoText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: logoText.length > 3 ? 10 : 20,
                fontWeight: FontWeight.bold,
                color: darkText || lightLogo ? Colors.black87 : Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}