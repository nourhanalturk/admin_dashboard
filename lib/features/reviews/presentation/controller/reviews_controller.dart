import 'package:get/get.dart';
import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/config/constants/supabase_tables_constants.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/storage/local/doctor_session.dart';

import '../../../../config/di/di.dart';
import '../../domain/model/doctor_review_model.dart';
import 'package:tender/core/widgets/app_snackbar.dart';

class ReviewsController extends GetxController {
  List<DoctorReviewModel> reviews = [];
  bool isLoading = true;
  double averageRating = 0;
  final Map<String, String> patientNamesByAppointment = <String, String>{};

  int get doctorId => DoctorSession.doctorId;

  @override
  void onInit() {
    super.onInit();
    fetchReviews();
  }

  Future<void> fetchReviews() async {
    isLoading = true;
    update();
    try {
      final response = await supabase
          .from(SupabaseTableConstants.doctorReviews)
          .select()
          .eq(SupabaseFieldsConstants.doctorId, doctorId)
          .order(SupabaseFieldsConstants.createdAt, ascending: false);

      reviews = (response as List<dynamic>)
          .map((e) => DoctorReviewModel.fromJson(e as Map<String, dynamic>))
          .toList();

      await _loadPatientNames();
      await _loadAverageRating();
    } catch (e) {
      reviews = [];
      AppSnackbar.show(ManagerStrings.errorOccurred, e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> _loadPatientNames() async {
    try {
      final response = await supabase
          .from(SupabaseTableConstants.appointments)
          .select(
              '${SupabaseFieldsConstants.appointmentId}, ${SupabaseFieldsConstants.dependentName}')
          .eq(SupabaseFieldsConstants.doctorId, doctorId);

      patientNamesByAppointment.clear();
      for (final row in response as List<dynamic>) {
        final item = row as Map<String, dynamic>;
        final id = item[SupabaseFieldsConstants.appointmentId]?.toString() ?? '';
        final name = item[SupabaseFieldsConstants.dependentName]?.toString() ?? '';
        if (id.isNotEmpty && name.isNotEmpty) {
          patientNamesByAppointment[id] = name;
        }
      }
    } catch (_) {
      // Names are a nice-to-have; reviews still render without them.
    }
  }

  Future<void> _loadAverageRating() async {
    if (reviews.isEmpty) {
      averageRating = 0;
      return;
    }
    final sum = reviews.fold<int>(
        0, (int total, DoctorReviewModel review) => total + review.rating);
    averageRating = sum / reviews.length;
  }

  String patientNameFor(DoctorReviewModel review) =>
      patientNamesByAppointment[review.appointmentId] ?? '';
}
