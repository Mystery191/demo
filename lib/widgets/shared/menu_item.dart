import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData leading;
  final Color leadingColor;
  final VoidCallback? onTap;
  final bool danger;

  const MenuItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leading,
    required this.leadingColor,
    this.onTap,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFD),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: leadingColor.withOpacity(0.12),
              child: Icon(leading, color: leadingColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: danger ? Colors.redAccent : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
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
            Icon(
              danger ? Icons.logout : Icons.chevron_right,
              color: danger ? Colors.redAccent : Colors.black45,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
