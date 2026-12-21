import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../config/constants/constants.dart';
import '../../../../../core/resources/manager_colors.dart';
import '../../../../../core/resources/manager_font_size.dart';
import '../../../../../core/resources/manager_height.dart';
import '../../../../../core/resources/manager_icon_size.dart';
import '../../../../../core/resources/manager_icons.dart';
import '../../../../../core/resources/manager_opacity.dart';
import '../../../../../core/resources/manager_radius.dart';
import '../../../../../core/resources/manager_strings.dart';
import '../../../../../core/resources/manager_styles.dart';
import '../../../../../core/resources/manager_width.dart';
import '../../../../../core/storage/local/doctor_session.dart';
import '../../controller/dashboard_controller.dart';

Widget sideBar({
  required BuildContext context,
  required Size size,
  required DashboardController controller,
  double scale = 1.0,
}) {
  final isArabic = context.locale.languageCode == Constants.arabic;

  return Container(
    width: size.width * ManagerOpacity.op0_16 * scale,
    decoration: const BoxDecoration(gradient: ManagerColors.primaryGradient),
    child: Padding(
      padding: EdgeInsets.symmetric(
        vertical: size.width * ManagerOpacity.op0_02 * scale,
        horizontal: ManagerWidth.w12 * scale,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: ManagerHeight.h16 * scale),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ManagerWidth.w8 * scale),
            child: Text(
              ManagerStrings.doctorHunt,
              style: getBoldTextStyle(
                fontSize: ManagerFontSize.s24 * scale,
                color: ManagerColors.white,
              ),
            ),
          ),
          SizedBox(height: ManagerHeight.h12 * scale),
          Container(
            height: ManagerHeight.h1 * scale,
            margin: EdgeInsets.symmetric(horizontal: ManagerWidth.w8 * scale),
            color: ManagerColors.white.withOpacity(ManagerOpacity.op0_2),
          ),
          SizedBox(height: ManagerHeight.h20 * scale),
          Expanded(
            child: ListView.builder(
              itemCount: controller.tabs.length,
              itemBuilder: (context, index) {
                final isSelected = controller.selectedTabIndex == index;
                final tab = controller.tabs[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: ManagerWidth.w8 * scale),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? ManagerColors.white
                          : ManagerColors.transparent,
                      borderRadius: BorderRadius.circular(ManagerRadius.r12),
                      border: isSelected
                          ? null
                          : Border.all(
                              color: ManagerColors.white
                                  .withOpacity(ManagerOpacity.op0_3),
                            ),
                    ),
                    child: Material(
                      color: ManagerColors.transparent,
                      child: ListTile(
                        leading: SvgPicture.asset(
                          tab.icon,
                          width: ManagerIconSize.s20 * scale,
                          height: ManagerIconSize.s20 * scale,
                          color: isSelected
                              ? ManagerColors.mintPrimary
                              : ManagerColors.white,
                        ),
                        title: Text(
                          tab.title,
                          style: getBoldTextStyle(
                            fontSize: ManagerFontSize.s13 * scale,
                            color: isSelected
                                ? ManagerColors.mintPrimary
                                : ManagerColors.white,
                          ),
                        ),
                        onTap: () => controller.changeTabIndex(index),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          ListTile(
            leading: Icon(
              ManagerIcons.language,
              color: ManagerColors.white,
              size: ManagerIconSize.s20 * scale,
            ),
            title: Text(
              isArabic ? Constants.englishName : Constants.arabicName,
              style: getRegularTextStyle(
                fontSize: ManagerFontSize.s12 * scale,
                color: ManagerColors.white,
              ),
            ),
            onTap: () => controller.changeLanguage(
              context,
              isArabic ? Constants.english : Constants.arabic,
            ),
          ),
          ListTile(
            leading: Icon(
              ManagerIcons.logout,
              color: ManagerColors.white,
              size: ManagerIconSize.s20 * scale,
            ),
            title: Text(
              ManagerStrings.logout,
              style: getRegularTextStyle(
                fontSize: ManagerFontSize.s12 * scale,
                color: ManagerColors.white,
              ),
            ),
            onTap: controller.logout,
          ),
          if (DoctorSession.doctorName.isNotEmpty)
            Padding(
              padding: EdgeInsets.all(ManagerWidth.w8 * scale),
              child: Text(
                DoctorSession.doctorName,
                style: getRegularTextStyle(
                  fontSize: ManagerFontSize.s12 * scale,
                  color: ManagerColors.white.withOpacity(ManagerOpacity.op0_8),
                ),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    ),
  );
}
