import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/resources/manager_width.dart';

Widget messageItem({
  required bool isSender,
  required String message,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: ManagerHeight.h4),
    child: Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints:
            const BoxConstraints(maxWidth: ManagerValues.messageMaxWidth),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: ManagerWidth.w12,
            vertical: ManagerHeight.h8,
          ),
          decoration: BoxDecoration(
            color:
                isSender ? ManagerColors.mintPrimary : ManagerColors.mintMist,
            borderRadius: BorderRadius.circular(ManagerRadius.r12),
          ),
          child: Text(
            message,
            style: getMediumTextStyle(
              fontSize: ManagerFontSize.s13,
              color: isSender ? ManagerColors.white : ManagerColors.mintInk,
            ),
          ),
        ),
      ),
    ),
  );
}
