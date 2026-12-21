import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/core/extensions/extensions.dart';


import 'config/constants/constants.dart';
import 'config/constants/env_constants.dart';
import 'core/local/locale_controller.dart';
import 'core/local/locales.dart';
import 'core/widgets/app_snackbar.dart';
import 'core/storage/local/app_settings_prefs.dart';
import 'core/resources/manager_colors.dart';
import 'core/resources/manager_fonts.dart';
import 'core/storage/local/doctor_session.dart';

void main() async {
  await initModule();

  // Keep EasyLocalization and the app's own locale preference in sync.
  // Old builds stored translated labels ("Arabic") instead of "ar".
  final AppSettingsPrefs appPrefs = instance<AppSettingsPrefs>();
  await appPrefs.setLocale(appPrefs.getLocale());
  await EasyLocalization.ensureInitialized();

  runApp(   EasyLocalization(
    supportedLocales: localeSettings.locales,
    path: translationPath,
    fallbackLocale: localeSettings.defaultLocale,
    startLocale: localeSettings.defaultLocale,
    child: const MyApp(),
  ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      scaffoldMessengerKey: AppSnackbar.key,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: ThemeData(
        fontFamily: ManagerFontFamily.fontFamily,
        scaffoldBackgroundColor: ManagerColors.mintSurface,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ManagerColors.mintPrimary,
          primary: ManagerColors.mintPrimary,
          surface: ManagerColors.mintSurface,
        ),
        useMaterial3: false,
      ),
      builder: (context, child) {
        final isArabic = context.locale.languageCode == Constants.arabic;
        return Directionality(
          textDirection: isArabic ? ui.TextDirection.rtl : ui.TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        );
      },
      initialRoute:
          DoctorSession.isLoggedIn ? Routes.dashboard : Routes.login,
      onGenerateRoute: RouteGenerator.getRoute,
      debugShowCheckedModeBanner: dotenv.env[EnvConstants.debug].onNullBool(),
    );
  }
}
