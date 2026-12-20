import 'package:tender/config/di/di.dart';

import 'app_settings_prefs.dart';

/// Holds the doctor identity selected at login so every feature queries
/// Supabase with the same doctor_id instead of a hardcoded value.
class DoctorSession {
  static AppSettingsPrefs get _prefs => instance<AppSettingsPrefs>();

  static int get doctorId => _prefs.getDoctorId();

  static String get doctorName => _prefs.getDoctorName();

  static String get doctorPhone => _prefs.getDoctorPhone();

  static Future<void> save({
    required int doctorId,
    String? doctorName,
    String? doctorPhone,
  }) =>
      _prefs.setDoctorSession(
        doctorId: doctorId,
        doctorName: doctorName,
        doctorPhone: doctorPhone,
      );

  static Future<void> clear() => _prefs.clearDoctorSession();

  static bool get isLoggedIn => _prefs.getUserLoggedIn();
}
