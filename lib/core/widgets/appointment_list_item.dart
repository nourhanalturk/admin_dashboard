import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tender/core/extensions/extensions.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/features/appointment/domain/model/appointment_model.dart';

import '../resources/manager_opacity.dart';
import 'glass_card.dart';
import 'status_chip.dart';

class AppointmentListItem extends StatelessWidget {
  final Appointment appointment;
  final String statusLabel;
  final String supportLabel;
  final Color statusBackground;
  final Color statusForeground;
  final VoidCallback? onTap;
  final List<Widget>? actions;

  const AppointmentListItem({
    super.key,
    required this.appointment,
    required this.statusLabel,
    required this.supportLabel,
    required this.statusBackground,
    required this.statusForeground,
    this.onTap,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = appointment.dependentImageUrl.onNull();
    return Padding(
      padding: EdgeInsets.only(bottom: ManagerHeight.h12),
      child: GlassCard(
        padding: EdgeInsets.all(ManagerHeight.h16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(ManagerRadius.r20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                            size: ManagerFontSize.s24,
                          )
                        : null,
                  ),
                  SizedBox(width: ManagerWidth.w12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appointment.dependentName.onNull().isEmpty
                              ? ManagerStrings.patientName
                              : appointment.dependentName.onNull(),
                          style: getBoldTextStyle(
                            fontSize: ManagerFontSize.s16,
                            color: ManagerColors.mintInk,
                          ),
                        ),
                        SizedBox(height: ManagerHeight.h4),
                        Text(
                          DateFormat('dd MMM yyyy, hh:mm a')
                              .format(appointment.appointmentTime.toLocal()),
                          style: getRegularTextStyle(
                            fontSize: ManagerFontSize.s12,
                            color: ManagerColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  StatusChip(
                    label: statusLabel,
                    background: statusBackground,
                    foreground: statusForeground,
                  ),
                ],
              ),
              SizedBox(height: ManagerHeight.h12),
              Wrap(
                spacing: ManagerWidth.w8,
                runSpacing: ManagerWidth.w8,
                children: [
                  StatusChip(
                    label: appointment.isSupported
                        ? ManagerStrings.supportedConsultation
                        : ManagerStrings.paidConsultation,
                    background: appointment.isSupported
                        ? ManagerColors.mintMist
                        : ManagerColors.lightGrey.withOpacity(
                            ManagerOpacity.op0_3),
                    foreground: appointment.isSupported
                        ? ManagerColors.mintText
                        : ManagerColors.grey,
                  ),
                  StatusChip(
                    label: supportLabel,
                    background: ManagerColors.mintSurface,
                    foreground: ManagerColors.mintText,
                  ),
                ],
              ),
              if (actions != null && actions!.isNotEmpty) ...[
                SizedBox(height: ManagerHeight.h12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: actions!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
