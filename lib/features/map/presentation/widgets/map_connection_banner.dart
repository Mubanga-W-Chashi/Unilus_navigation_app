import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class MapConnectionBanner extends StatelessWidget {
  const MapConnectionBanner({
    super.key,
    required this.label,
    required this.icon,
    required this.accent,
    required this.background,
    required this.border,
  });

  final String label;
  final IconData icon;
  final Color accent;
  final Color background;
  final Color border;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Icon(icon, color: accent),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
