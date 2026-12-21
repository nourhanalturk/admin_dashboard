import 'package:flutter/material.dart';
import 'package:get/get.dart' show SnackPosition;
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_radius.dart';

/// App-wide snack bars.
///
/// Flutter 3.47 changed [Overlay.maybeOf] to resolve the overlay through an
/// inherited marker that only exists below each `OverlayEntry`. Get 4.7.2's
/// `Get.snackbar` passes the Overlay's own `_Theater` element to [Overlay.of],
/// so every snackbar throws "No Overlay widget found" on this Flutter version.
///
/// A [ScaffoldMessenger] attached to the root `GetMaterialApp` does not depend
/// on that internal detail, so all user feedback goes through this helper.
class AppSnackbar {
  AppSnackbar._();

  static final GlobalKey<ScaffoldMessengerState> key =
      GlobalKey<ScaffoldMessengerState>();

  static const Duration defaultDuration = Duration(seconds: 4);

  static void show(
    String title,
    String message, {
    SnackPosition? snackPosition,
    Color? backgroundColor,
    Color? colorText,
    Duration? duration,
  }) {
    final ScaffoldMessengerState? messenger = key.currentState;
    if (messenger == null) return;

    final String content =
        message.trim().isEmpty ? title : '$title\n$message';
    final Color foreground = colorText ?? ManagerColors.white;

    // `snackPosition` is kept for source compatibility with the old Get calls;
    // ScaffoldMessenger owns placement (floating, bottom) consistently.
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(content, style: TextStyle(color: foreground)),
          backgroundColor: backgroundColor ?? ManagerColors.mintPrimary,
          duration: duration ?? defaultDuration,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(ManagerRadius.r12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ManagerRadius.r12),
          ),
        ),
      );
  }
}
