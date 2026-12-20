import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../core/resources/manager_colors.dart';
import '../../../../../core/resources/manager_font_size.dart';
import '../../../../../core/resources/manager_height.dart';
import '../../../../../core/resources/manager_icon_size.dart';
import '../../../../../core/resources/manager_icons.dart';
import '../../../../../core/resources/manager_images.dart';
import '../../../../../core/resources/manager_strings.dart';
import '../../../../../core/resources/manager_width.dart';
import '../../../../../core/widgets/dashboard_section_header.dart';
import '../../../../../core/widgets/dashboard_stat_card.dart';
import '../../../../../core/widgets/glass_card.dart';
import '../../../../../core/widgets/responsive.dart';
import '../../../../../core/widgets/shimmer/upcoming_appointment_shimmer.dart';
import '../../../../../core/widgets/support_balance_card.dart';
import '../../controller/dashboard_controller.dart';
import 'responsive_pie_charts.dart';

class OverviewView extends StatelessWidget {
  const OverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GetBuilder<DashboardController>(
      builder: (controller) {
        return ListView(
          children: [
            DashboardSectionHeader(
              title: ManagerStrings.overView,
              subtitle: ManagerStrings.welcomeDoctor,
            ),
            SizedBox(height: size.height * ManagerOpacityValue.headerSpacing),
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > ManagerWidth.w900
                    ? ManagerGridColumns.four
                    : constraints.maxWidth > ManagerWidth.w600
                        ? ManagerGridColumns.two
                        : ManagerGridColumns.one;
                return GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: ManagerWidth.w12,
                  mainAxisSpacing: ManagerWidth.w12,
                  childAspectRatio: ManagerGridColumns.cardAspectRatio,
                  children: [
                    DashboardStatCard(
                      title: ManagerStrings.patientsWhoBooked,
                      value: '${controller.totalPatientsWithAppointments}',
                      icon: ManagerIcons.person,
                    ),
                    DashboardStatCard(
                      title: ManagerStrings.upcomingAppointments,
                      value: '${controller.totalPatientsWithUpcomingAppointments}',
                      icon: ManagerIcons.calendar,
                      accent: ManagerColors.mintSupport,
                    ),
                    DashboardStatCard(
                      title: ManagerStrings.completedAppointments,
                      value: '${controller.completedAppointments}',
                      icon: ManagerIcons.check,
                      accent: ManagerColors.greenColor,
                    ),
                    DashboardStatCard(
                      title: ManagerStrings.pendingSupport,
                      value: '${controller.pendingSupportRequests}',
                      icon: ManagerIcons.shield,
                      accent: ManagerColors.darkOrange,
                    ),
                    DashboardStatCard(
                      title: ManagerStrings.remainingHours,
                      value: controller.supportAllocation == null
                          ? ManagerStrings.noContent
                          : '${controller.supportAllocation!.remainingHours}',
                      icon: ManagerIcons.clock,
                      accent: ManagerColors.mintSupport,
                    ),
                    DashboardStatCard(
                      title: ManagerStrings.totalReviews,
                      value: '${controller.totalReviews}',
                      icon: ManagerIcons.star,
                      accent: ManagerColors.yellow,
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: size.height * ManagerOpacityValue.headerSpacing),
            SupportBalanceCard(
              allocations: controller.supportAllocations,
              total: controller.supportAllocation,
            ),
            SizedBox(height: size.height * ManagerOpacityValue.headerSpacing),
            DashboardSectionHeader(
              title: ManagerStrings.nearestAppointments,
              trailing: TextButton(
                onPressed: () => controller.changeTabIndex(ManagerTabIndex.appointments),
                child: Text(ManagerStrings.viewAll),
              ),
            ),
            SizedBox(height: ManagerHeight.h12),
            controller.isUpcomingAppointmentsLoading
                ? const UpcomingAppointmentsShimmer()
                : controller.upcomingAppointments.isEmpty
                    ? GlassCard(
                        child: Column(
                          children: [
                            Image.asset(
                              ManagerImages.doctorDuty,
                              height: ManagerHeight.h100,
                            ),
                            SizedBox(height: ManagerHeight.h20),
                            Text(
                              ManagerStrings.noUpcomingAppointmentsYet,
                              style: TextStyle(
                                fontSize: ManagerFontSize.s16,
                                color: ManagerColors.mutedText,
                              ),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        children: List.generate(
                          controller.upcomingAppointments.length,
                          (index) {
                            final model = controller.upcomingAppointments[index];
                            final hasImage = model.dependentImageUrl.isNotEmpty;
                            return Padding(
                              padding: EdgeInsets.only(bottom: ManagerHeight.h12),
                              child: GlassCard(
                                padding: EdgeInsets.all(ManagerWidth.w12),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: ManagerRadiusValue.avatar,
                                      backgroundColor: ManagerColors.mintMist,
                                      backgroundImage: hasImage
                                          ? NetworkImage(model.dependentImageUrl)
                                          : null,
                                      child: hasImage
                                          ? null
                                          : Icon(
                                              ManagerIcons.person,
                                              color: ManagerColors.mintPrimary,
                                              size: ManagerIconSize.s20,
                                            ),
                                    ),
                                    SizedBox(width: ManagerWidth.w12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            model.dependentName.isEmpty
                                                ? ManagerStrings.patientName
                                                : model.dependentName,
                                            style: TextStyle(
                                              fontSize: Responsive.isDesktop(context)
                                                  ? ManagerFontSize.s16
                                                  : ManagerFontSize.s13,
                                              fontWeight: FontWeight.bold,
                                              color: ManagerColors.mintInk,
                                            ),
                                          ),
                                          SizedBox(height: ManagerHeight.h4),
                                          Text(
                                            DateFormat('dd MMM yyyy, hh:mm a')
                                                .format(DateTime.parse(
                                                    model.appointmentTime)),
                                            style: TextStyle(
                                              fontSize: ManagerFontSize.s12,
                                              color: ManagerColors.mutedText,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () => controller
                                          .changeTabIndex(ManagerTabIndex.appointments),
                                      icon: Icon(
                                        ManagerIcons.settings,
                                        color: ManagerColors.mintPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
            ResponsivePieCharts(
              isColumn: Responsive.isMobile(context) || Responsive.isTablet(context),
              controller: controller,
            ),
          ],
        );
      },
    );
  }
}

/// Layout values kept centralized instead of inline in the view.
abstract class ManagerOpacityValue {
  static const double headerSpacing = 0.03;
}

abstract class ManagerGridColumns {
  static const int one = 1;
  static const int two = 2;
  static const int four = 4;
  static const double cardAspectRatio = 2.4;
}

abstract class ManagerRadiusValue {
  static const double avatar = 25.0;
}

abstract class ManagerTabIndex {
  static const int appointments = 2;
}
