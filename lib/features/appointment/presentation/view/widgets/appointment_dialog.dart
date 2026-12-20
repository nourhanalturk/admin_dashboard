import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tender/core/extensions/extensions.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_status.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/appointment_status_style.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/status_chip.dart';
import 'package:tender/core/widgets/support_proof_dialog.dart';

import '../../../../../features/appointment/presentation/controller/appointment_controller.dart';
import '../../../domain/model/appointment_model.dart';

class AppointmentDetailDialog extends StatelessWidget {
  final Appointment appointment;
  final AppointmentController controller;

  const AppointmentDetailDialog({
    super.key,
    required this.appointment,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final style = AppointmentStatusStyle.of(appointment.status);
    final imageUrl = appointment.dependentImageUrl.onNull();

    return Dialog(
      backgroundColor: ManagerColors.transparent,
      elevation: ManagerOpacityValue.dialogElevation,
      insetPadding: EdgeInsets.all(ManagerWidth.w15),
      child: ConstrainedBox(
        constraints:
            const BoxConstraints(maxWidth: ManagerValues.detailDialogMaxWidth),
        child: GlassCard(
          color: ManagerColors.white,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: ManagerRadius.r25,
                      backgroundColor: ManagerColors.mintMist,
                      backgroundImage:
                          imageUrl.isEmpty ? null : NetworkImage(imageUrl),
                      child: imageUrl.isEmpty
                          ? Icon(
                              ManagerIcons.person,
                              color: ManagerColors.mintPrimary,
                            )
                          : null,
                    ),
                    SizedBox(width: ManagerWidth.w12),
                    Expanded(
                      child: Text(
                        appointment.dependentName.onNull().isEmpty
                            ? ManagerStrings.patientName
                            : appointment.dependentName.onNull(),
                        style: getBoldTextStyle(
                          fontSize: ManagerFontSize.s20,
                          color: ManagerColors.mintInk,
                        ),
                      ),
                    ),
                    StatusChip(
                      label: controller.statusLabel(appointment),
                      background: style.background,
                      foreground: style.foreground,
                    ),
                  ],
                ),
                SizedBox(height: ManagerHeight.h16),
                _infoRow(ManagerStrings.contactNumber,
                    appointment.contactNumber.onNull()),
                _infoRow(
                  ManagerStrings.appointmentTime,
                  DateFormat('dd MMM yyyy, hh:mm a')
                      .format(appointment.appointmentTime.toLocal()),
                ),
                _infoRow(
                  ManagerStrings.consultationType,
                  appointment.isSupported
                      ? ManagerStrings.supportedConsultation
                      : ManagerStrings.paidConsultation,
                ),
                _infoRow(
                  ManagerStrings.supportStatus,
                  controller.supportLabel(appointment),
                ),
                if (appointment.supportDocumentPath != null &&
                    appointment.supportDocumentPath!.isNotEmpty)
                  TextButton.icon(
                    onPressed: () => _showProof(context),
                    icon: Icon(
                      ManagerIcons.document,
                      color: ManagerColors.mintPrimary,
                    ),
                    label: Text(ManagerStrings.viewProof),
                  ),
                SizedBox(height: ManagerHeight.h8),
                Wrap(
                  spacing: ManagerWidth.w8,
                  runSpacing: ManagerWidth.w8,
                  children: [
                    if (appointment.status == ManagerStatus.pending)
                      _action(
                        label: ManagerStrings.confirmAppointment,
                        icon: ManagerIcons.check,
                        color: ManagerColors.mintPrimary,
                        onPressed: () => controller.updateStatus(
                          appointment,
                          ManagerStatus.confirmed,
                        ),
                      ),
                    if (!appointment.isCompleted && !appointment.isCancelled)
                      _action(
                        label: ManagerStrings.markDone,
                        icon: ManagerIcons.check,
                        color: ManagerColors.greenColor,
                        onPressed: () => controller.updateStatus(
                          appointment,
                          ManagerStatus.done,
                        ),
                      ),
                    if (!appointment.isCancelled)
                      _action(
                        label: ManagerStrings.cancelAppointment,
                        icon: ManagerIcons.close,
                        color: ManagerColors.redColor,
                        onPressed: () => controller.updateStatus(
                          appointment,
                          ManagerStatus.canceled,
                        ),
                      ),
                    if (appointment.hasPendingSupport) ...[
                      _action(
                        label: ManagerStrings.approve,
                        icon: ManagerIcons.check,
                        color: ManagerColors.mintSupport,
                        onPressed: () => controller.updateSupportStatus(
                          appointment,
                          ManagerStatus.supportApproved,
                        ),
                      ),
                      _action(
                        label: ManagerStrings.reject,
                        icon: ManagerIcons.close,
                        color: ManagerColors.darkOrange,
                        onPressed: () => controller.updateSupportStatus(
                          appointment,
                          ManagerStatus.supportRejected,
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: ManagerHeight.h8),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(ManagerStrings.close),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: ManagerHeight.h8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: ManagerWidth.w100,
            child: Text(
              label,
              style: getRegularTextStyle(
                fontSize: ManagerFontSize.s12,
                color: ManagerColors.mutedText,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: getMediumTextStyle(
                fontSize: ManagerFontSize.s13,
                color: ManagerColors.mintInk,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _action({
    required String label,
    required IconData icon,
    required Color color,
    required Future<bool> Function() onPressed,
  }) {
    return TextButton.icon(
      onPressed: controller.isUpdating
          ? null
          : () async {
              final success = await onPressed();
              if (success && Get.key.currentState?.canPop() == true) {
                Get.back();
              }
            },
      icon: Icon(icon, color: color, size: ManagerFontSize.s16),
      label: Text(label),
      style: TextButton.styleFrom(foregroundColor: color),
    );
  }

  void _showProof(BuildContext context) {
    final path = appointment.supportDocumentPath?.trim() ?? '';
    if (path.isEmpty) return;
    showDialog(
      context: context,
      builder: (_) => SupportProofDialog(
        proofUrl: controller.resolveProofUrl(path),
        onCopy: () => controller.copyProofLink(path),
      ),
    );
  }
}

abstract class ManagerOpacityValue {
  static const double dialogElevation = 0;
}
