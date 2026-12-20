import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/features/available_times/domain/model/available_times_model.dart';
import 'package:tender/features/available_times/presentation/controller/available_times_controller.dart';

class EditAvailableTimesDialog extends StatelessWidget {
  final AvailableTimesModel item;
  final AvailableTimesController controller;

  const EditAvailableTimesDialog({
    super.key,
    required this.item,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ManagerColors.transparent,
      insetPadding: EdgeInsets.all(ManagerWidth.w15),
      child: ConstrainedBox(
        constraints:
            const BoxConstraints(maxWidth: ManagerValues.detailDialogMaxWidth),
        child: GlassCard(
          color: ManagerColors.white,
          child: GetBuilder<AvailableTimesController>(
            builder: (_) => SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(
                        ManagerIcons.calendar,
                        color: ManagerColors.mintPrimary,
                        size: ManagerFontSize.s20,
                      ),
                      SizedBox(width: ManagerWidth.w8),
                      Expanded(
                        child: Text(
                          item.availableDate.toLocal().toString().split(' ')[0],
                          style: getBoldTextStyle(
                            fontSize: ManagerFontSize.s20,
                            color: ManagerColors.mintInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ManagerHeight.h16),
                  _slotLabel(ManagerStrings.paidSlots),
                  SizedBox(height: ManagerHeight.h8),
                  Wrap(
                    spacing: ManagerWidth.w8,
                    runSpacing: ManagerWidth.w8,
                    children: [
                      ...item.availableTimes.map(
                        (time) => Chip(
                          label: Text(time),
                          backgroundColor: ManagerColors.mintMist,
                          deleteIcon: Icon(
                            ManagerIcons.close,
                            size: ManagerFontSize.s16,
                          ),
                          onDeleted: () => controller.removeTime(item, time),
                        ),
                      ),
                      _addSlotButton(
                        label: ManagerStrings.addNewTime,
                        onPicked: (value) => controller.addTime(item, value),
                      ),
                    ],
                  ),
                  SizedBox(height: ManagerHeight.h16),
                  _slotLabel(ManagerStrings.supportedSlots),
                  SizedBox(height: ManagerHeight.h4),
                  Text(
                    '${ManagerStrings.remainingHours}: '
                    '${controller.availableSupportedSlots}',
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
                      ...item.supportedAvailableTimes.map(
                        (time) => Chip(
                          label: Text(time),
                          backgroundColor: ManagerColors.mintMist,
                          deleteIcon: Icon(
                            ManagerIcons.close,
                            size: ManagerFontSize.s16,
                          ),
                          onDeleted: () =>
                              controller.removeSupportedTime(item, time),
                        ),
                      ),
                      _addSlotButton(
                        label: ManagerStrings.addSupportedTime,
                        onPicked: (value) =>
                            controller.addSupportedTime(item, value),
                      ),
                    ],
                  ),
                  SizedBox(height: ManagerHeight.h16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: Text(
                        ManagerStrings.close,
                        style:
                            const TextStyle(color: ManagerColors.mintPrimary),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _slotLabel(String label) {
    return Text(
      label,
      style: getMediumTextStyle(
        fontSize: ManagerFontSize.s14,
        color: ManagerColors.mintText,
      ),
    );
  }

  Widget _addSlotButton({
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
      onPressed: () => _pickAndAdd(onPicked),
    );
  }

  Future<void> _pickAndAdd(ValueChanged<String> onPicked) async {
    final picked = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
    );
    if (picked == null) return;
    onPicked(
      '${picked.hour.toString().padLeft(ManagerValues.timePadWidth, '0')}:'
      '${picked.minute.toString().padLeft(ManagerValues.timePadWidth, '0')}',
    );
  }
}
