import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/widgets/appointment_list_item.dart';
import 'package:tender/core/widgets/appointment_status_style.dart';
import 'package:tender/core/widgets/dashboard_section_header.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/support_balance_card.dart';

import '../../../../core/resources/manager_width.dart';
import '../controller/appointment_controller.dart';
import 'widgets/appointment_dialog.dart';

class AppointmentsView extends StatelessWidget {
  const AppointmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppointmentController>(
      builder: (controller) {
        final appointments = controller.visibleAppointments;
        return ListView(
          children: [
            DashboardSectionHeader(
              title: ManagerStrings.appointments,
              subtitle:
                  '${controller.completedCount} ${ManagerStrings.completedAppointments}',
            ),
            SizedBox(height: ManagerHeight.h16),
            SupportBalanceCard(
              allocations: controller.supportAllocations,
              total: controller.supportAllocation,
              isLoading: controller.isLoadingSupportAllocation,
            ),
            SizedBox(height: ManagerHeight.h16),
            TextField(
              onChanged: controller.search,
              decoration: InputDecoration(
                hintText: ManagerStrings.searchPatient,
                prefixIcon: Icon(
                  ManagerIcons.search,
                  color: ManagerColors.mintPrimary,
                ),
                filled: true,
                fillColor: ManagerColors.mintSurface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(ManagerRadius.r12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: ManagerHeight.h12),
            SizedBox(
              height: ManagerHeight.h40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.filters.length,
                separatorBuilder: (_, __) =>
                    SizedBox(width: ManagerWidth.w8),
                itemBuilder: (context, index) {
                  final filter = controller.filters[index];
                  final isSelected = controller.selectedFilter == filter;
                  return FilterChip(
                    label: Text(controller.filterLabel(filter)),
                    selected: isSelected,
                    onSelected: (_) => controller.changeFilter(filter),
                    selectedColor: ManagerColors.mintMist,
                    checkmarkColor: ManagerColors.mintPrimary,
                    backgroundColor: ManagerColors.white,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? ManagerColors.mintPrimary
                          : ManagerColors.mutedText,
                      fontSize: ManagerFontSize.s12,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: ManagerHeight.h16),
            if (controller.isLoading)
              const Center(child: CircularProgressIndicator())
            else if (appointments.isEmpty)
              GlassCard(
                child: Center(
                  child: Text(
                    ManagerStrings.noAppointmentsToShow,
                    style: TextStyle(
                      color: ManagerColors.mutedText,
                      fontSize: ManagerFontSize.s16,
                    ),
                  ),
                ),
              )
            else
              ...appointments.map((appointment) {
                final style =
                    AppointmentStatusStyle.of(appointment.status);
                return AppointmentListItem(
                  appointment: appointment,
                  statusLabel: controller.statusLabel(appointment),
                  supportLabel: controller.supportLabel(appointment),
                  statusBackground: style.background,
                  statusForeground: style.foreground,
                  onTap: () => showDialog(
                    context: context,
                    builder: (_) => AppointmentDetailDialog(
                      appointment: appointment,
                      controller: controller,
                    ),
                  ),
                );
              }),
          ],
        );
      },
    );
  }
}
