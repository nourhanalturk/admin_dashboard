import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/core/resources/manager_status.dart';

class Appointment {
  final String appointmentId;
  final int doctorId;
  final String patientId;
  final DateTime appointmentTime;
  final String? status;
  final String? dependentName;
  final String? contactNumber;
  final String? dependentImageUrl;
  final DateTime createdAt;
  final String? consultationType;
  final String? supportStatus;
  final String? supportDocumentPath;

  Appointment({
    required this.appointmentId,
    required this.doctorId,
    required this.patientId,
    required this.appointmentTime,
    required this.status,
    required this.dependentName,
    required this.contactNumber,
    required this.dependentImageUrl,
    required this.createdAt,
    this.consultationType,
    this.supportStatus,
    this.supportDocumentPath,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      appointmentId: json[SupabaseFieldsConstants.appointmentId]?.toString() ?? '',
      doctorId: json[SupabaseFieldsConstants.doctorId] is int
          ? json[SupabaseFieldsConstants.doctorId] as int
          : int.tryParse(
                  json[SupabaseFieldsConstants.doctorId]?.toString() ?? '') ??
              0,
      patientId: json[SupabaseFieldsConstants.patientId]?.toString() ?? '',
      appointmentTime: _parseDate(json[SupabaseFieldsConstants.appointmentTime]),
      status: json[SupabaseFieldsConstants.status]?.toString() ??
          ManagerStatus.pending,
      dependentName: json[SupabaseFieldsConstants.dependentName]?.toString(),
      contactNumber: json[SupabaseFieldsConstants.contactNumber]?.toString(),
      dependentImageUrl:
          json[SupabaseFieldsConstants.dependentImageUrl]?.toString(),
      createdAt: _parseDate(json[SupabaseFieldsConstants.createdAt]),
      consultationType:
          json[SupabaseFieldsConstants.consultationType]?.toString(),
      supportStatus: json[SupabaseFieldsConstants.supportStatus]?.toString(),
      supportDocumentPath:
          json[SupabaseFieldsConstants.supportDocumentPath]?.toString(),
    );
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is DateTime) return value;
    return DateTime.tryParse(value.toString()) ?? DateTime.now();
  }

  bool get isCompleted => ManagerStatus.isCompleted(status);

  bool get isCancelled => ManagerStatus.isCancelled(status);

  bool get isUpcoming => ManagerStatus.isUpcoming(status);

  bool get isSupported => ManagerStatus.isSupported(consultationType);

  bool get hasPendingSupport =>
      supportStatus?.trim().toLowerCase() == ManagerStatus.supportPending;
}
