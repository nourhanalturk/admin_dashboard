import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/extensions/extensions.dart';
import '../../config/di/di.dart';
import '../storage/local/app_settings_prefs.dart';

String translationPath = 'assets/translations';

/// Single entry point for changing the dashboard language.
///
/// EasyLocalization is the only source of truth, so a locale switch rebuilds
/// the whole widget tree immediately and does not require a restart. GetX is
/// deliberately kept out of this path (widgets read `context.locale`).
Future<void> changeDashboardLanguage(
  BuildContext context,
  String languageCode,
) async {
  final String code = languageCode.pareWithDefaultLocale();
  final Locale locale = Locale(code);

  // Read the inherited widget before the first await to avoid using a
  // BuildContext across an async gap.
  final easyLocalization = EasyLocalization.of(context);
  final bool isSupported =
      easyLocalization?.supportedLocales.contains(locale) ?? false;

  await instance<AppSettingsPrefs>().setLocale(code);
  if (easyLocalization != null && isSupported) {
    await easyLocalization.setLocale(locale);
  }
}

class LocaleController extends GetxController {
  Locale? locale;
  final AppSettingsPrefs _appSettingsPrefs = instance<AppSettingsPrefs>();

  /// Kept for compatibility with older callers; delegates to the one switch.
  Future<void> changeLanguage(String langCode, [BuildContext? context]) {
    final BuildContext? ctx = context ?? Get.context;
    if (ctx == null) return Future.value();
    return changeDashboardLanguage(ctx, langCode);
  }

  @override
  void onInit() {
    super.onInit();
    final appLocale = _appSettingsPrefs.getLocale().pareWithDefaultLocale();
    locale = _getLocaleFromString(appLocale);
  }

  Locale _getLocaleFromString(String appLocale) {
    switch (appLocale) {
      case 'ar':
        return const Locale('ar');
      default:
        return const Locale('en');
    }
  }
}
