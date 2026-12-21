import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:tender/config/constants/constants.dart';
import 'package:tender/core/local/locale_controller.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/resources/manager_opacity.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/responsive.dart';
import 'package:tender/features/login/presentation/controller/login_controller.dart';
import 'package:tender/core/widgets/app_snackbar.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (controller) {
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(gradient: ManagerColors.primaryGradient),
            child: Center(
              child: SingleChildScrollView(
                child: Responsive(
                  mobile: _buildLoginCard(context,
                      widthFactor: ManagerOpacity.op0_9, controller: controller),
                  tablet: _buildLoginCard(context,
                      widthFactor: ManagerOpacity.op0_6, controller: controller),
                  desktop: _buildLoginCard(context,
                      widthFactor: ManagerOpacity.op0_4, controller: controller),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoginCard(BuildContext context,
      {required double widthFactor, required LoginController controller}) {
    final size = MediaQuery.of(context).size;
    final isArabic = context.locale.languageCode == Constants.arabic;

    return GlassCard(
      width: size.width * widthFactor,
      padding: EdgeInsets.all(ManagerWidth.w20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.center,
            child: SvgPicture.asset(
              ManagerImages.logo,
              height: ManagerHeight.h100,
            ),
          ),
          SizedBox(height: ManagerHeight.h20),
          Text(
            ManagerStrings.doctorHunt,
            textAlign: TextAlign.center,
            style: getBoldTextStyle(
              fontSize: ManagerFontSize.s24,
              color: ManagerColors.mintInk,
            ),
          ),
          SizedBox(height: ManagerHeight.h8),
          Text(
            ManagerStrings.login,
            textAlign: TextAlign.center,
            style: getRegularTextStyle(
              fontSize: ManagerFontSize.s14,
              color: ManagerColors.mutedText,
            ),
          ),
          SizedBox(height: ManagerHeight.h24),
          TextField(
            controller: controller.idController,
            keyboardType: TextInputType.number,
            decoration: _fieldDecoration(ManagerStrings.enterYourId),
          ),
          SizedBox(height: ManagerHeight.h16),
          TextField(
            controller: controller.phoneController,
            keyboardType: TextInputType.phone,
            decoration: _fieldDecoration(ManagerStrings.enterYourPhone),
          ),
          SizedBox(height: ManagerHeight.h16),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: () => changeDashboardLanguage(
                context,
                isArabic ? Constants.english : Constants.arabic,
              ),
              icon: Icon(ManagerIcons.language),
              label: Text(
                isArabic ? Constants.englishName : Constants.arabicName,
              ),
              style: TextButton.styleFrom(
                foregroundColor: ManagerColors.mintPrimary,
              ),
            ),
          ),
          SizedBox(height: ManagerHeight.h8),
          ElevatedButton(
            onPressed: controller.isLoading
                ? null
                : () async {
                    final success = await controller.loginDoctor();
                    if (success) {
                      controller.navigateToDashboard();
                    } else {
                      AppSnackbar.show(ManagerStrings.cacheError,
                          ManagerStrings.invalidPhoneOrId);
                    }
                  },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, ManagerHeight.h50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(ManagerRadius.r12),
              ),
              backgroundColor: ManagerColors.mintPrimary,
            ),
            child: controller.isLoading
                ? const CircularProgressIndicator(color: ManagerColors.white)
                : Text(
                    ManagerStrings.login,
                    style: getBoldTextStyle(
                      fontSize: ManagerFontSize.s18,
                      color: ManagerColors.white,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  InputDecoration _fieldDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: ManagerColors.mintMist,
      labelStyle: TextStyle(color: ManagerColors.mintText),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
        borderSide: const BorderSide(color: ManagerColors.mintSoftBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
        borderSide: const BorderSide(color: ManagerColors.mintSoftBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
        borderSide: const BorderSide(color: ManagerColors.mintPrimary),
      ),
    );
  }
}
