import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/config/constants/supabase_tables_constants.dart';
import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/core/storage/local/doctor_session.dart';
import 'package:tender/core/widgets/app_snackbar.dart';

class LoginController extends GetxController {
  var isLoading = false;
  final idController = TextEditingController();
  final phoneController = TextEditingController();

  Future<bool> loginDoctor() async {
    try {
      isLoading = true;
      update();

      final response = await supabase
          .from(SupabaseTableConstants.doctors)
          .select()
          .eq(SupabaseFieldsConstants.doctorId, int.parse(idController.text))
          .eq(SupabaseFieldsConstants.phone, phoneController.text);

      isLoading = false;
      update();


      if (response.isNotEmpty) {
        final doctor = response.first as Map<String, dynamic>;
        await DoctorSession.save(
          doctorId: int.parse(idController.text.trim()),
          doctorName: doctor[SupabaseFieldsConstants.name]?.toString(),
          doctorPhone: doctor[SupabaseFieldsConstants.phone]?.toString(),
        );
        return true;
      } else {
        return false;
      }
    } catch (e) {
      isLoading = false;
      update();

      AppSnackbar.show(ManagerStrings.errorOccurred, e.toString());
      return false;
    }
  }
  navigateToDashboard(){
    Get.offAllNamed(Routes.dashboard);
  }

  Future<void> logout() async {
    await DoctorSession.clear();
    Get.offAllNamed(Routes.login);
  }
}
