import 'package:flutter/material.dart';

import '../resources/manager_colors.dart';
import '../resources/manager_font_size.dart';
import '../resources/manager_height.dart';
import '../resources/manager_opacity.dart';
import '../resources/manager_styles.dart';
import 'glass_card.dart';

class DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? accent;

  const DashboardStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final color = accent ?? ManagerColors.mintPrimary;
    return GlassCard(
      padding: EdgeInsets.all(ManagerHeight.h16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(ManagerHeight.h12),
            decoration: BoxDecoration(
              color: color.withOpacity(ManagerOpacity.op0_1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: ManagerFontSize.s24),
          ),
          SizedBox(width: ManagerHeight.h12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: getBoldTextStyle(
                    fontSize: ManagerFontSize.s24,
                    color: ManagerColors.mintInk,
                  ),
                ),
                SizedBox(height: ManagerHeight.h4),
                Text(
                  title,
                  style: getRegularTextStyle(
                    fontSize: ManagerFontSize.s12,
                    color: ManagerColors.mutedText,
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
