import 'package:flutter/material.dart';

import '../resources/manager_colors.dart';
import '../resources/manager_font_size.dart';
import '../resources/manager_radius.dart';
import '../resources/manager_styles.dart';
import '../resources/manager_width.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;

  const StatusChip({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ManagerWidth.w12,
        vertical: ManagerWidth.w4,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
      ),
      child: Text(
        label,
        style: getBoldTextStyle(
          fontSize: ManagerFontSize.s12,
          color: foreground,
        ),
      ),
    );
  }
}
