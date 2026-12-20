import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/dashboard_section_header.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/support_balance_card.dart';
import 'package:tender/features/available_times/domain/model/available_times_model.dart';
import 'package:tender/features/available_times/presentation/controller/available_times_controller.dart';
import 'package:tender/features/available_times/presentation/view/widgets/add_new_date_dialog.dart';
import 'package:tender/features/available_times/presentation/view/widgets/delete_dialog.dart';
import 'package:tender/features/available_times/presentation/view/widgets/edit_available_times_dialog.dart';
import 'package:tender/features/available_times/presentation/view/widgets/view_times_dialog.dart';

class AvailableTimesView extends StatelessWidget {
  const AvailableTimesView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return GetBuilder<AvailableTimesController>(
      builder: (controller) => ListView(
        children: [
          DashboardSectionHeader(
            title: ManagerStrings.manageYourAvailability,
            subtitle: ManagerStrings.supportedSlots,
            trailing: ElevatedButton.icon(
              onPressed: () => showDialog(
                context: context,
                builder: (_) => AddNewDateDialog(controller: controller),
              ),
              icon: Icon(ManagerIcons.add),
              label: Text(ManagerStrings.addNewDate),
              style: ElevatedButton.styleFrom(
                backgroundColor: ManagerColors.mintPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ManagerRadius.r12),
                ),
              ),
            ),
          ),
          SizedBox(height: size.height * ManagerValues.headerSpacing),
          SupportBalanceCard(
            allocations: controller.supportAllocations,
            total: controller.supportAllocation,
          ),
          SizedBox(height: size.height * ManagerValues.headerSpacing),
          if (controller.availableTimesList.isEmpty)
            GlassCard(
              child: Column(
                children: [
                  Icon(
                    ManagerIcons.calendar,
                    size: ManagerIconSize.s60,
                    color: ManagerColors.mintDisabled,
                  ),
                  SizedBox(height: ManagerHeight.h16),
                  Text(
                    ManagerStrings.noAvailableTimes,
                    style: getBoldTextStyle(
                      fontSize: ManagerFontSize.s18,
                      color: ManagerColors.mintInk,
                    ),
                  ),
                  SizedBox(height: ManagerHeight.h8),
                  Text(
                    ManagerStrings.addYourFirstDate,
                    style: getRegularTextStyle(
                      fontSize: ManagerFontSize.s13,
                      color: ManagerColors.mutedText,
                    ),
                  ),
                ],
              ),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount =
                    constraints.maxWidth > ManagerWidth.w900
                        ? ManagerValues.gridFour
                        : constraints.maxWidth > ManagerWidth.w600
                            ? ManagerValues.gridTwo
                            : ManagerValues.gridOne;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.availableTimesList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: ManagerWidth.w15,
                    mainAxisSpacing: ManagerWidth.w15,
                    childAspectRatio: ManagerValues.cardAspectRatio,
                  ),
                  itemBuilder: (context, index) {
                    final item = controller.availableTimesList[index];
                    return _dateCard(context, controller, item);
                  },
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _dateCard(
    BuildContext context,
    AvailableTimesController controller,
    AvailableTimesModel item,
  ) {
    final date = item.availableDate.toLocal();
    return GlassCard(
      padding: EdgeInsets.all(ManagerWidth.w15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  DateFormat('EEE, MMM d').format(date),
                  style: getBoldTextStyle(
                    fontSize: ManagerFontSize.s18,
                    color: ManagerColors.mintInk,
                  ),
                ),
              ),
              _countBadge(
                '${item.availableTimes.length} ${ManagerStrings.times}',
              ),
            ],
          ),
          SizedBox(height: ManagerHeight.h4),
          Text(
            DateFormat('yyyy').format(date),
            style: getRegularTextStyle(
              fontSize: ManagerFontSize.s12,
              color: ManagerColors.mutedText,
            ),
          ),
          SizedBox(height: ManagerHeight.h8),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _slotLabel(ManagerStrings.paidSlots),
                  _slotChips(item.availableTimes, ManagerColors.mintPrimary),
                  SizedBox(height: ManagerHeight.h8),
                  _slotLabel(ManagerStrings.supportedSlots),
                  _slotChips(
                    item.supportedAvailableTimes,
                    ManagerColors.mintSupport,
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => TimesDialog(item: item),
                ),
                icon: Icon(
                  ManagerIcons.view,
                  color: ManagerColors.mintPrimary,
                ),
              ),
              IconButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => EditAvailableTimesDialog(
                    item: item,
                    controller: controller,
                  ),
                ),
                icon: Icon(
                  ManagerIcons.edit,
                  color: ManagerColors.mintPrimary,
                ),
              ),
              IconButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => DeleteDateDialog(
                    controller: controller,
                    item: item,
                  ),
                ),
                icon: Icon(ManagerIcons.delete, color: ManagerColors.redColor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _slotLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: ManagerHeight.h4),
      child: Text(
        label,
        style: getMediumTextStyle(
          fontSize: ManagerFontSize.s12,
          color: ManagerColors.mutedText,
        ),
      ),
    );
  }

  Widget _slotChips(List<String> times, Color color) {
    if (times.isEmpty) {
      return Text(
        ManagerStrings.noAvailableTimes,
        style: getRegularTextStyle(
          fontSize: ManagerFontSize.s11,
          color: ManagerColors.mintDisabled,
        ),
      );
    }
    return Wrap(
      spacing: ManagerHeight.h6,
      runSpacing: ManagerHeight.h6,
      children: times
          .take(ManagerValues.visibleSlotCount)
          .map(
            (time) => Container(
              padding: EdgeInsets.symmetric(
                horizontal: ManagerHeight.h8,
                vertical: ManagerHeight.h4,
              ),
              decoration: BoxDecoration(
                color: color.withOpacity(ManagerValues.slotOpacity),
                borderRadius: BorderRadius.circular(ManagerRadius.r12),
              ),
              child: Text(
                time,
                style: getMediumTextStyle(
                  fontSize: ManagerFontSize.s12,
                  color: color,
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _countBadge(String label) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ManagerWidth.w8,
        vertical: ManagerWidth.w4,
      ),
      decoration: BoxDecoration(
        color: ManagerColors.mintMist,
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
      ),
      child: Text(
        label,
        style: getMediumTextStyle(
          fontSize: ManagerFontSize.s12,
          color: ManagerColors.mintText,
        ),
      ),
    );
  }
}
