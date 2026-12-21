import 'package:flutter/material.dart';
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
import 'package:tender/features/available_times/domain/model/available_times_model.dart';
import 'package:tender/features/available_times/presentation/controller/available_times_controller.dart';

class DeleteDateDialog extends StatelessWidget {
  final AvailableTimesController controller;
  final AvailableTimesModel item;

  const DeleteDateDialog({
    super.key,
    required this.controller,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ManagerColors.transparent,
      insetPadding: EdgeInsets.all(ManagerWidth.w15),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: ManagerValues.confirmDialogMaxWidth,
        ),
        child: GlassCard(
          color: ManagerColors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                ManagerIcons.delete,
                size: ManagerFontSize.s40,
                color: ManagerColors.redColor,
              ),
              SizedBox(height: ManagerHeight.h16),
              Text(
                ManagerStrings.confirmDeletion,
                style: getBoldTextStyle(
                  fontSize: ManagerFontSize.s20,
                  color: ManagerColors.mintInk,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ManagerHeight.h8),
              Text(
                ManagerStrings.areYouSureDeleteDateAppointments,
                style: getRegularTextStyle(
                  fontSize: ManagerFontSize.s13,
                  color: ManagerColors.mutedText,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ManagerHeight.h24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: ManagerHeight.h12,
                        ),
                        side: const BorderSide(
                            color: ManagerColors.mintSoftBorder),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(ManagerRadius.r12),
                        ),
                      ),
                      child: Text(
                        ManagerStrings.cancel,
                        style: getMediumTextStyle(
                          fontSize: ManagerFontSize.s13,
                          color: ManagerColors.mutedText,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: ManagerWidth.w8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        controller.deleteDate(item);
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ManagerColors.redColor,
                        padding: EdgeInsets.symmetric(
                          vertical: ManagerHeight.h12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(ManagerRadius.r12),
                        ),
                      ),
                      child: Text(
                        ManagerStrings.confirm,
                        style: getMediumTextStyle(
                          fontSize: ManagerFontSize.s13,
                          color: ManagerColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
