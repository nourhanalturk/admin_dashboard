import 'package:shared_preferences/shared_preferences.dart';
import '../../../config/constants/constants.dart';
import '../../../config/constants/shared_prefs_constants.dart';
import 'package:tender/core/extensions/extensions.dart';

class AppSettingsPrefs {
  final SharedPreferences _sharedPreferences;

  clear() {
    _sharedPreferences.clear();
  }

  AppSettingsPrefs(
    this._sharedPreferences,
  );

  Future<void> setToken({
    required String token,
  }) async {
    await _sharedPreferences.setString(
      Constants.token,
      token,
    );
  }

  /// Get the user token
  String getToken() {
    return _sharedPreferences.getString(Constants.token).onNull();
  }

  /// Set if the user logged in is true
  Future<void> setUserLoggedIn() async {
    await _sharedPreferences.setBool(
      Constants.isLoggedIn,
      true,
    );
  }

  /// Get if the user logged
  bool getUserLoggedIn() {
    return _sharedPreferences
        .getBool(
          Constants.isLoggedIn,
        )
        .onNull();
  }

  Future<void> setLocale(String locale) async {
    await _sharedPreferences.setString(SharedPrefsConstants.locale, locale);
  }

  String getLocale() {
    return _sharedPreferences
        .getString(SharedPrefsConstants.locale)
        .pareWithDefaultLocale();
  }

  /// The doctor signed in from the doctors table.
  Future<void> setDoctorSession({
    required int doctorId,
    String? doctorName,
    String? doctorPhone,
  }) async {
    await _sharedPreferences.setInt(SharedPrefsConstants.doctorId, doctorId);
    if (doctorName != null) {
      await _sharedPreferences.setString(
        SharedPrefsConstants.doctorName,
        doctorName,
      );
    }
    if (doctorPhone != null) {
      await _sharedPreferences.setString(
        SharedPrefsConstants.doctorPhone,
        doctorPhone,
      );
    }
    await setUserLoggedIn();
  }

  /// Returns 0 until a doctor signs in; login always persists the real id.
  int getDoctorId() => _sharedPreferences.getInt(SharedPrefsConstants.doctorId) ??
      SharedPrefsConstants.noDoctorId;

  String getDoctorName() =>
      _sharedPreferences.getString(SharedPrefsConstants.doctorName).onNull();

  String getDoctorPhone() =>
      _sharedPreferences.getString(SharedPrefsConstants.doctorPhone).onNull();

  Future<void> clearDoctorSession() async {
    await _sharedPreferences.remove(SharedPrefsConstants.doctorId);
    await _sharedPreferences.remove(SharedPrefsConstants.doctorName);
    await _sharedPreferences.remove(SharedPrefsConstants.doctorPhone);
    await _sharedPreferences.setBool(Constants.isLoggedIn, false);
  }
}
