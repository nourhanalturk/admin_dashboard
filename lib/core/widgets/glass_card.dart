import 'package:flutter/material.dart';

import '../resources/manager_colors.dart';
import '../resources/manager_radius.dart';
import '../resources/manager_width.dart';

/// Frosted mint card used across the dashboard screens.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final Color? color;
  final double? radius;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.width,
    this.color,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: padding ?? EdgeInsets.all(ManagerWidth.w20),
      decoration: BoxDecoration(
        color: color ?? ManagerColors.glassWhiteStrong,
        borderRadius: BorderRadius.circular(radius ?? ManagerRadius.r20),
        border: Border.all(color: ManagerColors.glassWhiteBorder),
        boxShadow: [
          BoxShadow(
            color: ManagerColors.mintShadow,
            blurRadius: ManagerRadius.r20,
            offset: Offset(ManagerWidth.w0, ManagerWidth.w4),
          ),
        ],
      ),
      // ListTile paints its background and ink on the nearest Material.
      // Without this transparent Material, the decoration above it would
      // hide those effects and Flutter asserts in debug mode.
      child: Material(
        type: MaterialType.transparency,
        child: child,
      ),
    );
  }
}
