import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/config/constants/supabase_tables_constants.dart';
import 'package:tender/core/resources/manager_status.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/storage/local/doctor_session.dart';

import '../../../../config/di/di.dart';
import '../../domain/model/appointment_model.dart';
import '../../domain/model/support_allocation_model.dart';
import 'package:tender/core/widgets/app_snackbar.dart';

class AppointmentController extends GetxController {
  List<Appointment> appointments = [];
  bool isLoading = true;
  bool isUpdating = false;
  String selectedFilter = ManagerStatus.filterUpcoming;
  String searchQuery = '';

  SupportAllocationModel? supportAllocation;
  List<SupportAllocationModel> supportAllocations = [];
  bool isLoadingSupportAllocation = false;

  final List<String> filters = const [
    ManagerStatus.filterUpcoming,
    ManagerStatus.filterPast,
    ManagerStatus.filterAll,
    ManagerStatus.filterSupported,
    ManagerStatus.done,
    ManagerStatus.canceled,
  ];

  @override
  void onInit() {
    super.onInit();
    fetchAppointments();
    fetchSupportAllocation();
  }

  Future<void> fetchAppointments() async {
    try {
      isLoading = true;
      update();

      final response = await supabase
          .from(SupabaseTableConstants.appointments)
          .select()
          .eq(SupabaseFieldsConstants.doctorId, DoctorSession.doctorId)
          .order(SupabaseFieldsConstants.appointmentTime, ascending: false);

      appointments = (response as List<dynamic>)
          .map((e) => Appointment.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      appointments = [];
      AppSnackbar.show(ManagerStrings.errorOccurred, e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> fetchSupportAllocation() async {
    isLoadingSupportAllocation = true;
    update();
    try {
      final response = await supabase
          .from(SupabaseTableConstants.doctorSupportAllocations)
          .select('${SupabaseFieldsConstants.allocatedHours}, '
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
          .eq(SupabaseFieldsConstants.doctorId, DoctorSession.doctorId)
          .eq(SupabaseFieldsConstants.status, ManagerStatus.active);

      supportAllocations = (response as List<dynamic>)
          .map(
              (e) => SupportAllocationModel.fromJson(e as Map<String, dynamic>))
          .toList();
      supportAllocation = supportAllocations.isEmpty
          ? null
          : SupportAllocationModel.aggregate(supportAllocations);
    } catch (_) {
      supportAllocations = [];
      supportAllocation = null;
    } finally {
      isLoadingSupportAllocation = false;
      update();
    }
  }

  int get remainingSupportedHours => supportAllocation?.remainingHours ?? 0;

  List<Appointment> get visibleAppointments {
    final query = searchQuery.trim().toLowerCase();
    final now = DateTime.now();
    final filtered = appointments.where((appointment) {
      final matchesFilter = switch (selectedFilter) {
        ManagerStatus.filterAll => true,
        ManagerStatus.filterUpcoming =>
          appointment.appointmentTime.isAfter(now) && appointment.isUpcoming,
        ManagerStatus.filterPast => !appointment.appointmentTime.isAfter(now) ||
            appointment.isCompleted ||
            appointment.isCancelled,
        ManagerStatus.filterSupported => appointment.isSupported,
        ManagerStatus.done => appointment.isCompleted,
        ManagerStatus.canceled => appointment.isCancelled,
        _ => appointment.status?.trim().toLowerCase() == selectedFilter,
      };
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return appointment.dependentName?.toLowerCase().contains(query) == true ||
          appointment.contactNumber?.contains(query) == true;
    }).toList();

    filtered.sort((a, b) {
      final compare = a.appointmentTime.compareTo(b.appointmentTime);
      return selectedFilter == ManagerStatus.filterUpcoming
          ? compare
          : -compare;
    });
    return filtered;
  }

  List<Appointment> get supportRequests => appointments
      .where((appointment) => appointment.hasPendingSupport)
      .toList();

  int get completedCount =>
      appointments.where((appointment) => appointment.isCompleted).length;

  int get upcomingCount =>
      appointments.where((appointment) => appointment.isUpcoming).length;

  void changeFilter(String filter) {
    selectedFilter = filter;
    update();
  }

  void search(String value) {
    searchQuery = value;
    update();
  }

  String statusLabel(Appointment appointment) {
    final status = appointment.status?.trim().toLowerCase() ?? '';
    if (ManagerStatus.isCompleted(status)) return ManagerStrings.statusDone;
    if (ManagerStatus.isCancelled(status)) {
      return ManagerStrings.statusCancelled;
    }
    if (status == ManagerStatus.confirmed) {
      return ManagerStrings.statusConfirmed;
    }
    return ManagerStrings.statusPending;
  }

  String filterLabel(String filter) {
    switch (filter) {
      case ManagerStatus.filterAll:
        return ManagerStrings.filterAll;
      case ManagerStatus.filterUpcoming:
        return ManagerStrings.filterUpcoming;
      case ManagerStatus.filterPast:
        return ManagerStrings.filterPast;
      case ManagerStatus.filterSupported:
        return ManagerStrings.filterSupported;
      case ManagerStatus.done:
        return ManagerStrings.filterCompleted;
      case ManagerStatus.canceled:
        return ManagerStrings.filterCancelled;
      default:
        return ManagerStrings.filterAll;
    }
  }

  String supportLabel(Appointment appointment) {
    final status = appointment.supportStatus?.trim().toLowerCase() ?? '';
    switch (status) {
      case ManagerStatus.supportApproved:
        return ManagerStrings.supportApproved;
      case ManagerStatus.supportRejected:
        return ManagerStrings.supportRejected;
      case ManagerStatus.supportPending:
        return ManagerStrings.supportPending;
      default:
        return ManagerStrings.supportNotRequired;
    }
  }

  Future<bool> updateStatus(Appointment appointment, String status) async {
    return _updateField(
      appointment: appointment,
      values: {SupabaseFieldsConstants.status: status},
      successMessage: ManagerStrings.statusUpdatedSuccessfully,
    );
  }

  Future<bool> updateSupportStatus(
      Appointment appointment, String status) async {
    return _updateField(
      appointment: appointment,
      values: {SupabaseFieldsConstants.supportStatus: status},
      successMessage: ManagerStrings.supportUpdatedSuccessfully,
    );
  }

  Future<bool> _updateField({
    required Appointment appointment,
    required Map<String, dynamic> values,
    required String successMessage,
  }) async {
    isUpdating = true;
    update();
    try {
      await supabase
          .from(SupabaseTableConstants.appointments)
          .update(values)
          .eq(SupabaseFieldsConstants.appointmentId, appointment.appointmentId);
      AppSnackbar.show(ManagerStrings.success, successMessage);
      await fetchAppointments();
      return true;
    } catch (e) {
      AppSnackbar.show(ManagerStrings.errorOccurred, e.toString());
      return false;
    } finally {
      isUpdating = false;
      update();
    }
  }

  /// The patient app saves a public Storage URL, but older rows may hold a
  /// raw Storage path. Resolve both so the proof can always be previewed.
  String resolveProofUrl(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return '';
    if (trimmed.startsWith('http')) return trimmed;
    return supabase.storage
        .from(SupabaseTableConstants.patientImagesBucket)
        .getPublicUrl(trimmed);
  }

  Future<void> copyProofLink(String value) async {
    final url = resolveProofUrl(value);
    if (url.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: url));
    AppSnackbar.show(ManagerStrings.success, ManagerStrings.linkCopied);
  }
}
