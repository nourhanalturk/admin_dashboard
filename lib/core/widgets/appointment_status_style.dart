import 'package:flutter/material.dart';

import '../resources/manager_colors.dart';
import '../resources/manager_status.dart';

/// Central status -> color mapping used by chips in every appointments screen.
class AppointmentStatusStyle {
  final Color background;
  final Color foreground;

  const AppointmentStatusStyle({
    required this.background,
    required this.foreground,
  });

  static AppointmentStatusStyle of(String? status) {
    final value = status?.trim().toLowerCase() ?? '';
    if (ManagerStatus.isCompleted(value)) {
      return const AppointmentStatusStyle(
        background: ManagerColors.mintMist,
        foreground: ManagerColors.mintText,
      );
    }
    if (ManagerStatus.isCancelled(value)) {
      return const AppointmentStatusStyle(
        background: ManagerColors.lightGrey,
        foreground: ManagerColors.grey,
      );
    }
    if (value == ManagerStatus.confirmed) {
      return const AppointmentStatusStyle(
        background: ManagerColors.mintSurface,
        foreground: ManagerColors.mintPrimary,
      );
    }
    return const AppointmentStatusStyle(
      background: ManagerColors.mintLight,
      foreground: ManagerColors.mintInk,
    );
  }
}
