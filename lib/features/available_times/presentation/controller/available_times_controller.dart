import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/config/constants/supabase_tables_constants.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_status.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/storage/local/doctor_session.dart';
import 'package:tender/features/appointment/domain/model/support_allocation_model.dart';
import 'package:tender/features/available_times/domain/model/available_times_model.dart';

import '../../../../config/di/di.dart';
import 'package:tender/core/widgets/app_snackbar.dart';

class AvailableTimesController extends GetxController {
  List<AvailableTimesModel> availableTimesList = [];
  TextEditingController timeController = TextEditingController();
  bool showAddTimeField = false;
  DateTime? selectedDate;
  List<String> newTimes = [];
  List<String> newSupportedTimes = [];

  List<SupportAllocationModel> supportAllocations = [];
  SupportAllocationModel? supportAllocation;

  int get doctorId => DoctorSession.doctorId;

  int get remainingSupportedHours => supportAllocation?.remainingHours ?? 0;

  /// Supported slots already offered on present/future dates.
  int get scheduledSupportedSlots {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return availableTimesList
        .where((item) => !item.availableDate.isBefore(today))
        .fold<int>(0, (sum, item) => sum + item.supportedAvailableTimes.length);
  }

  /// Hours the doctor may still publish as supported slots.
  int get availableSupportedSlots {
    final remaining = remainingSupportedHours - scheduledSupportedSlots;
    return remaining < 0 ? 0 : remaining;
  }

  int get remainingSupportedSlotsForNewDate {
    final remaining = availableSupportedSlots - newSupportedTimes.length;
    return remaining < 0 ? 0 : remaining;
  }

  void toggleAddTimeField() {
    showAddTimeField = !showAddTimeField;
    update();
  }

  void addNewTime(String time) {
    if (time.trim().isEmpty || newTimes.contains(time)) return;
    newTimes.add(time.trim());
    update();
  }

  void removeNewTime(String time) {
    newTimes.remove(time);
    update();
  }

  void addNewSupportedTime(String time) {
    final value = time.trim();
    if (value.isEmpty || newSupportedTimes.contains(value)) return;
    if (remainingSupportedSlotsForNewDate <= ManagerValues.zero) {
      _showSupportLimit();
      return;
    }
    newSupportedTimes.add(value);
    update();
  }

  void removeNewSupportedTime(String time) {
    newSupportedTimes.remove(time);
    update();
  }

  Future<void> saveNewDate() async {
    if (selectedDate == null || (newTimes.isEmpty && newSupportedTimes.isEmpty)) {
      AppSnackbar.show(ManagerStrings.errorOccurred, ManagerStrings.selectDateAndTime);
      return;
    }
    if (newSupportedTimes.length > availableSupportedSlots) {
      _showSupportLimit();
      return;
    }

    final values = {
      SupabaseFieldsConstants.doctorId: doctorId,
      SupabaseFieldsConstants.availableDate: selectedDate!.toIso8601String(),
      SupabaseFieldsConstants.availableTime: List<String>.from(newTimes),
      SupabaseFieldsConstants.supportedAvailableTime:
          List<String>.from(newSupportedTimes),
    };

    try {
      await supabase.from(SupabaseTableConstants.availableTimes).insert(values);

      availableTimesList.add(
        AvailableTimesModel(
          availableDate: selectedDate!,
          availableTimes: List<String>.from(newTimes),
          supportedAvailableTimes: List<String>.from(newSupportedTimes),
        ),
      );

      selectedDate = null;
      newTimes.clear();
      newSupportedTimes.clear();
      showAddTimeField = false;

      update();
      AppSnackbar.show(ManagerStrings.success, ManagerStrings.timeAddedSuccessfully);
    } catch (error) {
      AppSnackbar.show(ManagerStrings.errorOccurred, error.toString());
    }
  }

  Future<void> addTime(AvailableTimesModel item, String newTime) async {
    if (newTime.trim().isEmpty) return;
    item.availableTimes.add(newTime.trim());
    update();
    await _updateTimes(item, ManagerStrings.timeAddedSuccessfully);
  }

  Future<void> removeTime(AvailableTimesModel item, String time) async {
    item.availableTimes.remove(time);
    update();
    await _updateTimes(item, ManagerStrings.timeRemovedSuccessfully);
  }

  Future<void> addSupportedTime(AvailableTimesModel item, String newTime) async {
    final value = newTime.trim();
    if (value.isEmpty) return;
    if (availableSupportedSlots <= ManagerValues.zero) {
      _showSupportLimit();
      return;
    }
    item.supportedAvailableTimes.add(value);
    update();
    await _updateTimes(item, ManagerStrings.supportedTimeAdded);
  }

  Future<void> removeSupportedTime(AvailableTimesModel item, String time) async {
    item.supportedAvailableTimes.remove(time);
    update();
    await _updateTimes(item, ManagerStrings.supportedTimeRemoved);
  }

  Future<void> _updateTimes(AvailableTimesModel item, String message) async {
    try {
      await supabase
          .from(SupabaseTableConstants.availableTimes)
          .update({
            SupabaseFieldsConstants.availableTime: item.availableTimes,
            SupabaseFieldsConstants.supportedAvailableTime:
                item.supportedAvailableTimes,
          })
          .eq(SupabaseFieldsConstants.doctorId, doctorId)
          .eq(
            SupabaseFieldsConstants.availableDate,
            item.availableDate.toIso8601String(),
          );
      timeController.clear();
      AppSnackbar.show(ManagerStrings.success, message);
    } catch (error) {
      AppSnackbar.show(ManagerStrings.errorOccurred, error.toString());
    }
  }

  void _showSupportLimit() {
    AppSnackbar.show(
      ManagerStrings.errorOccurred,
      ManagerStrings.supportSlotsLimitReached,
      backgroundColor: ManagerColors.mintMist,
      colorText: ManagerColors.mintInk,
    );
  }

  Future<void> fetchSupportAllocation() async {
    try {
      final response = await supabase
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
      supportAllocations = (response as List<dynamic>)
          .map((e) => SupportAllocationModel.fromJson(e as Map<String, dynamic>))
          .toList();
      supportAllocation = supportAllocations.isEmpty
          ? null
          : SupportAllocationModel.aggregate(supportAllocations);
    } catch (_) {
      supportAllocations = [];
      supportAllocation = null;
    }
  }

  Future<void> getDoctorAvailableTimes() async {
    try {
      final response = await supabase
          .from(SupabaseTableConstants.availableTimes)
          .select()
          .eq(SupabaseFieldsConstants.doctorId, doctorId);
      availableTimesList = (response as List<dynamic>)
          .map((e) => AvailableTimesModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (error) {
      AppSnackbar.show(ManagerStrings.errorOccurred, error.toString());
    }
    update();
  }

  Future<void> deleteDate(AvailableTimesModel item) async {
    try {
      await supabase
          .from(SupabaseTableConstants.availableTimes)
          .delete()
          .eq(SupabaseFieldsConstants.doctorId, doctorId)
          .eq(
            SupabaseFieldsConstants.availableDate,
            item.availableDate.toIso8601String(),
          );
      availableTimesList.remove(item);
      AppSnackbar.show(ManagerStrings.success, ManagerStrings.timeRemovedSuccessfully);
    } catch (error) {
      AppSnackbar.show(ManagerStrings.errorOccurred, error.toString());
    }
    update();
  }

  void addNewDate() {
    selectedDate = null;
    newTimes.clear();
    newSupportedTimes.clear();
    showAddTimeField = true;
    update();
  }

  @override
  void onInit() async {
    await Future.wait([
      getDoctorAvailableTimes(),
      fetchSupportAllocation(),
    ]);
    super.onInit();
  }
}
