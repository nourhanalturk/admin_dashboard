import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/resources/manager_colors.dart';
import '../../../../../core/resources/manager_font_size.dart';
import '../../../../../core/resources/manager_height.dart';
import '../../../../../core/resources/manager_radius.dart';
import '../../../../../core/resources/manager_strings.dart';
import '../../../../../core/resources/manager_styles.dart';
import '../../../../../core/widgets/glass_card.dart';
import '../../../domain/model/available_times_model.dart';

class TimesDialog extends StatelessWidget {
  final AvailableTimesModel item;

  const TimesDialog({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ManagerColors.transparent,
      child: GlassCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${ManagerStrings.availableTimes} ${DateFormat('dd MMM yyyy').format(item.availableDate.toLocal())}',
              style: getBoldTextStyle(
                fontSize: ManagerFontSize.s20,
                color: ManagerColors.mintInk,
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
              spacing: ManagerHeight.h8,
              runSpacing: ManagerHeight.h8,
              children: item.availableTimes
                  .map((time) => _chip(time, ManagerColors.mintPrimary))
                  .toList(),
            ),
            SizedBox(height: ManagerHeight.h16),
            Text(
              ManagerStrings.supportedSlots,
              style: getMediumTextStyle(
                fontSize: ManagerFontSize.s14,
                color: ManagerColors.mintText,
              ),
            ),
            SizedBox(height: ManagerHeight.h8),
            Wrap(
              spacing: ManagerHeight.h8,
              runSpacing: ManagerHeight.h8,
              children: item.supportedAvailableTimes
                  .map((time) => _chip(time, ManagerColors.mintSupport))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String time, Color color) {
    return Chip(
      label: Text(
        time,
        style: getMediumTextStyle(
          fontSize: ManagerFontSize.s14,
          color: ManagerColors.white,
        ),
      ),
      backgroundColor: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
      ),
    );
  }
}
