import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/features/available_times/presentation/controller/available_times_controller.dart';

class AddNewDateDialog extends StatelessWidget {
  final AvailableTimesController controller;

  const AddNewDateDialog({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Dialog(
      backgroundColor: ManagerColors.transparent,
      insetPadding: EdgeInsets.all(ManagerWidth.w15),
      child: GlassCard(
        width: size.width * ManagerValues.cardWidthFactor,
        child: GetBuilder<AvailableTimesController>(
          builder: (_) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                ManagerStrings.addNewDate,
                style: getBoldTextStyle(
                  fontSize: ManagerFontSize.s20,
                  color: ManagerColors.mintInk,
                ),
              ),
              SizedBox(height: ManagerHeight.h16),
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(ManagerValues.maxYear),
                  );
                  if (picked != null) {
                    controller.selectedDate = picked;
                    controller.update();
                  }
                },
                icon: Icon(
                  ManagerIcons.calendar,
                  color: ManagerColors.mintPrimary,
                ),
                label: Text(
                  controller.selectedDate == null
                      ? ManagerStrings.pickDate
                      : controller.selectedDate!.toLocal().toString().split(' ')[0],
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ManagerColors.mintInk,
                  side: const BorderSide(color: ManagerColors.mintSoftBorder),
                ),
              ),
              SizedBox(height: ManagerHeight.h16),
              Text(
                ManagerStrings.paidSlots,
                style: getMediumTextStyle(
                  fontSize: ManagerFontSize.s14,
                  color: ManagerColors.mintText,
                ),
              ),
              SizedBox(height: ManagerHeight.h8),
              Wrap(
                spacing: ManagerWidth.w8,
                runSpacing: ManagerWidth.w8,
                children: [
                  ...controller.newTimes.map(
                    (time) => Chip(
                      label: Text(time),
                      backgroundColor: ManagerColors.mintMist,
                      deleteIcon: Icon(
                        ManagerIcons.close,
                        size: ManagerFontSize.s16,
                      ),
                      onDeleted: () => controller.removeNewTime(time),
                    ),
                  ),
                  _addTimeButton(
                    label: ManagerStrings.addNewTime,
                    onPicked: (value) => controller.addNewTime(value),
                  ),
                ],
              ),
              SizedBox(height: ManagerHeight.h16),
              Text(
                ManagerStrings.supportedSlots,
                style: getMediumTextStyle(
                  fontSize: ManagerFontSize.s14,
                  color: ManagerColors.mintText,
                ),
              ),
              SizedBox(height: ManagerHeight.h4),
              Text(
                '${ManagerStrings.remainingHours}: '
                '${controller.remainingSupportedSlotsForNewDate}',
                style: getRegularTextStyle(
                  fontSize: ManagerFontSize.s12,
                  color: ManagerColors.mutedText,
                ),
              ),
              SizedBox(height: ManagerHeight.h8),
              Wrap(
                spacing: ManagerWidth.w8,
                runSpacing: ManagerWidth.w8,
                children: [
                  ...controller.newSupportedTimes.map(
                    (time) => Chip(
                      label: Text(time),
                      backgroundColor: ManagerColors.mintMist,
                      deleteIcon: Icon(
                        ManagerIcons.close,
                        size: ManagerFontSize.s16,
                      ),
                      onDeleted: () => controller.removeNewSupportedTime(time),
                    ),
                  ),
                  _addTimeButton(
                    label: ManagerStrings.addSupportedTime,
                    onPicked: (value) => controller.addNewSupportedTime(value),
                  ),
                ],
              ),
              SizedBox(height: ManagerHeight.h16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(ManagerStrings.cancel),
                  ),
                  SizedBox(width: ManagerWidth.w8),
                  ElevatedButton(
                    onPressed: () async {
                      await controller.saveNewDate();
                      if (controller.selectedDate == null) {
                        Navigator.of(context).pop();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ManagerColors.mintPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(ManagerRadius.r12),
                      ),
                    ),
                    child: Text(ManagerStrings.save),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addTimeButton({
    required String label,
    required ValueChanged<String> onPicked,
  }) {
    return ActionChip(
      label: Text(label),
      avatar: Icon(
        ManagerIcons.add,
        size: ManagerFontSize.s16,
        color: ManagerColors.mintPrimary,
      ),
      backgroundColor: ManagerColors.mintSurface,
      onPressed: () async {
        final picked = await showTimePicker(
          context: Get.context!,
          initialTime: TimeOfDay.now(),
        );
        if (picked == null) return;
        onPicked(
          '${picked.hour.toString().padLeft(ManagerValues.timePadWidth, '0')}:'
          '${picked.minute.toString().padLeft(ManagerValues.timePadWidth, '0')}',
        );
      },
    );
  }
}
