import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_status.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/appointment_list_item.dart';
import 'package:tender/core/widgets/dashboard_section_header.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/support_balance_card.dart';

import '../../domain/model/appointment_model.dart';
import '../controller/appointment_controller.dart';

class SupportRequestsView extends StatelessWidget {
  const SupportRequestsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppointmentController>(
      builder: (controller) {
        final requests = controller.supportRequests;
        return ListView(
          children: [
            DashboardSectionHeader(
              title: ManagerStrings.supportRequests,
              subtitle: ManagerStrings.pendingSupport,
              trailing: IconButton(
                onPressed: controller.fetchAppointments,
                icon: Icon(ManagerIcons.refresh),
                color: ManagerColors.mintPrimary,
              ),
            ),
            SizedBox(height: ManagerHeight.h20),
            SupportBalanceCard(
              allocations: controller.supportAllocations,
              total: controller.supportAllocation,
              isLoading: controller.isLoadingSupportAllocation,
            ),
            SizedBox(height: ManagerHeight.h20),
            if (controller.isLoading)
              const Center(child: CircularProgressIndicator())
            else if (requests.isEmpty)
              GlassCard(
                child: Center(
                  child: Text(
                    ManagerStrings.noSupportRequests,
                    style: TextStyle(
                      color: ManagerColors.mutedText,
                      fontSize: ManagerFontSize.s16,
                    ),
                  ),
                ),
              )
            else
              ...requests.map(
                (appointment) => AppointmentListItem(
                  appointment: appointment,
                  statusLabel: controller.statusLabel(appointment),
                  supportLabel: controller.supportLabel(appointment),
                  statusBackground: ManagerColors.mintMist,
                  statusForeground: ManagerColors.mintText,
                  actions: [
                    _supportAction(
                      controller: controller,
                      appointment: appointment,
                      status: ManagerStatus.supportApproved,
                      label: ManagerStrings.approve,
                      icon: ManagerIcons.check,
                      color: ManagerColors.mintPrimary,
                    ),
                    SizedBox(width: ManagerWidth.w8),
                    _supportAction(
                      controller: controller,
                      appointment: appointment,
                      status: ManagerStatus.supportRejected,
                      label: ManagerStrings.reject,
                      icon: ManagerIcons.close,
                      color: ManagerColors.redColor,
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _supportAction({
    required AppointmentController controller,
    required Appointment appointment,
    required String status,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    final busy = controller.isUpdating;
    return TextButton.icon(
      onPressed: busy
          ? null
          : () => controller.updateSupportStatus(appointment, status),
      icon: busy
          ? SizedBox(
              width: ManagerFontSize.s16,
              height: ManagerFontSize.s16,
              child: CircularProgressIndicator(
                strokeWidth: ManagerWidth.w2,
                color: color,
              ),
            )
          : Icon(icon, color: color),
      label: Text(label),
      style: TextButton.styleFrom(foregroundColor: color),
    );
  }
}
