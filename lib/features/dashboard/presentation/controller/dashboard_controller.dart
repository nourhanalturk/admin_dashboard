import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/config/constants/supabase_tables_constants.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/local/locale_controller.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/core/resources/manager_status.dart';
import 'package:tender/core/storage/local/doctor_session.dart';
import 'package:tender/features/dashboard/domain/model/tab_model.dart';

import '../../../../core/resources/manager_strings.dart';
import '../../domain/model/upcoming_patinet_appointment_model.dart';
import '../../../appointment/domain/model/support_allocation_model.dart';

class DashboardController extends GetxController {
  int selectedTabIndex = 0;
  bool isSidebarOpen = false;

  int get doctorId => DoctorSession.doctorId;

  List<TabModel> get tabs => [
        TabModel(icon: ManagerImages.home, title: ManagerStrings.home),
        TabModel(icon: ManagerImages.chat, title: ManagerStrings.chat),
        TabModel(
            icon: ManagerImages.appointment,
            title: ManagerStrings.viewAppointments),
        TabModel(
            icon: ManagerImages.clock, title: ManagerStrings.availableTimes),
        TabModel(
            icon: ManagerImages.data, title: ManagerStrings.patientsData),
        TabModel(
            icon: ManagerImages.notification, title: ManagerStrings.reviews),
        TabModel(
            icon: ManagerImages.appointment,
            title: ManagerStrings.supportRequests),
      ];

  void changeTabIndex(int index) {
    selectedTabIndex = index;
    update();
  }

  void toggleSidebar() {
    isSidebarOpen = !isSidebarOpen;
    update();
  }

  void closeSidebar() {
    isSidebarOpen = false;
    update();
  }

  Future<void> changeLanguage(BuildContext context, String languageCode) =>
      changeDashboardLanguage(context, languageCode);

  Future<void> logout() async {
    await DoctorSession.clear();
    Get.offAllNamed(Routes.login);
  }

  var totalPatients = 0;
  var totalPatientsWithAppointments = 0;
  int totalPatientsWithUpcomingAppointments = 0;
  int totalPatientsWithMessages = 0;

  /// Extra dashboard cards aligned with the patient app.
  int completedAppointments = 0;
  int pendingSupportRequests = 0;
  int totalReviews = 0;
  double averageRating = 0;
  SupportAllocationModel? supportAllocation;
  List<SupportAllocationModel> supportAllocations = [];

  Future<void> getTotalPatientsWithAppointments() async {
    try {
      final response = await supabase
          .from(SupabaseTableConstants.appointments)
          .select(SupabaseFieldsConstants.patientId)
          .eq(SupabaseFieldsConstants.doctorId, doctorId);

      final uniquePatientIds = (response as List<dynamic>)
          .map((e) => e[SupabaseFieldsConstants.patientId])
          .toSet();

      totalPatientsWithAppointments = uniquePatientIds.length;
      totalPatients = uniquePatientIds.length;
    } catch (_) {
      totalPatientsWithAppointments = 0;
      totalPatients = 0;
    }
    update();
  }

  Future<void> getTotalPatientsWithUpcomingAppointments(int doctorId) async {
    try {
      final response = await supabase
          .from(SupabaseTableConstants.appointments)
          .select(SupabaseFieldsConstants.patientId)
          .eq(SupabaseFieldsConstants.doctorId, doctorId)
          .gt(SupabaseFieldsConstants.appointmentTime, DateTime.now().toIso8601String());
      totalPatientsWithUpcomingAppointments =
          (response as List<dynamic>)
              .map((e) => e[SupabaseFieldsConstants.patientId])
              .toSet()
              .length;
    } catch (_) {
      totalPatientsWithUpcomingAppointments = 0;
    }
    update();
  }

  Future<void> getTotalPatientsWithMessages(int doctorId) async {
    try {
      final response = await supabase
          .from(SupabaseTableConstants.allChats)
          .select(SupabaseFieldsConstants.patientId)
          .eq(SupabaseFieldsConstants.doctorId, doctorId);
      totalPatientsWithMessages = (response as List<dynamic>)
          .map((e) => e[SupabaseFieldsConstants.patientId])
          .toSet()
          .length;
    } catch (_) {
      totalPatientsWithMessages = 0;
    }
    update();
  }

  List<UpcomingPatientAppointmentModel> upcomingAppointments = [];
  bool isUpcomingAppointmentsLoading = false;

  Future<void> fetchUpcomingAppointments(int doctorId) async {
    isUpcomingAppointmentsLoading = true;
    update();
    try {
      final response = await supabase
          .from(SupabaseTableConstants.appointments)
          .select(
              'patient_id, appointment_time, dependent_name, dependent_image_url, status')
          .gt(SupabaseFieldsConstants.appointmentTime, DateTime.now().toIso8601String())
          .eq(SupabaseFieldsConstants.doctorId, doctorId)
          .order(SupabaseFieldsConstants.appointmentTime, ascending: true);

      final Map<String, UpcomingPatientAppointmentModel> uniquePatients = {};
      for (final item in response as List<dynamic>) {
        final row = item as Map<String, dynamic>;
        final status = row[SupabaseFieldsConstants.status]?.toString() ?? '';
        if (!ManagerStatus.isUpcoming(status)) continue;
        final patientId = row[SupabaseFieldsConstants.patientId]?.toString() ?? '';
        if (patientId.isEmpty || uniquePatients.containsKey(patientId)) continue;
        uniquePatients[patientId] =
            UpcomingPatientAppointmentModel.fromJson(row);
        if (uniquePatients.length >= 3) break;
      }
      upcomingAppointments = uniquePatients.values.toList();
    } catch (_) {
      upcomingAppointments = [];
    } finally {
      isUpcomingAppointmentsLoading = false;
      update();
    }
  }

  /// Aggregates that mirror the new patient-app features.
  Future<void> fetchDashboardStats() async {
    try {
      final appointments = await supabase
          .from(SupabaseTableConstants.appointments)
          .select(
              '${SupabaseFieldsConstants.status}, ${SupabaseFieldsConstants.supportStatus}, ${SupabaseFieldsConstants.consultationType}')
          .eq(SupabaseFieldsConstants.doctorId, doctorId);

      completedAppointments = 0;
      pendingSupportRequests = 0;
      for (final item in appointments as List<dynamic>) {
        final row = item as Map<String, dynamic>;
        if (ManagerStatus.isCompleted(
            row[SupabaseFieldsConstants.status]?.toString())) {
          completedAppointments++;
        }
        if (row[SupabaseFieldsConstants.supportStatus]?.toString() ==
            ManagerStatus.supportPending) {
          pendingSupportRequests++;
        }
      }
    } catch (_) {
      completedAppointments = 0;
      pendingSupportRequests = 0;
    }

    try {
      final summary = await supabase
          .from(SupabaseTableConstants.doctorReviewSummary)
          .select('review_count, average_rating')
          .eq(SupabaseFieldsConstants.doctorId, doctorId)
          .maybeSingle();
      totalReviews =
          int.tryParse(summary?['review_count']?.toString() ?? '') ?? 0;
      averageRating =
          double.tryParse(summary?['average_rating']?.toString() ?? '') ?? 0;
    } catch (_) {
      totalReviews = 0;
      averageRating = 0;
    }

    try {
      final rows = await supabase
          .from(SupabaseTableConstants.doctorSupportAllocations)
          .select(
              '${SupabaseFieldsConstants.allocatedHours}, '
              '${SupabaseFieldsConstants.usedHours}, '
              '${SupabaseFieldsConstants.allocatedAmount}, '
              '${SupabaseFieldsConstants.usedAmount}, '
              '${SupabaseFieldsConstants.fundId}, '
              '${SupabaseFieldsConstants.supportFunds}('
              '${SupabaseFieldsConstants.fundName}, '
              '${SupabaseFieldsConstants.sponsor}, '
              '${SupabaseFieldsConstants.totalAmount}, '
              '${SupabaseFieldsConstants.remainingAmount}, '
              '${SupabaseFieldsConstants.currency})')
          .eq(SupabaseFieldsConstants.doctorId, doctorId)
          .eq(SupabaseFieldsConstants.status, ManagerStatus.active);
      supportAllocations = (rows as List<dynamic>)
          .map((e) => SupportAllocationModel.fromJson(e as Map<String, dynamic>))
          .toList();
      supportAllocation = supportAllocations.isEmpty
          ? null
          : SupportAllocationModel.aggregate(supportAllocations);
    } catch (_) {
      supportAllocations = [];
      supportAllocation = null;
    }
    update();
  }

  @override
  void onInit() {
    getTotalPatientsWithAppointments();
    getTotalPatientsWithUpcomingAppointments(doctorId);
    fetchUpcomingAppointments(doctorId);
    getTotalPatientsWithMessages(doctorId);
    fetchDashboardStats();
    super.onInit();
  }
}
