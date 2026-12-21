import 'package:tender/config/constants/supabase_fields_constants.dart';

class DoctorReviewModel {
  final String reviewId;
  final String appointmentId;
  final int doctorId;
  final String patientId;
  final int rating;
  final String? comment;
  final DateTime createdAt;

  DoctorReviewModel({
    required this.reviewId,
    required this.appointmentId,
    required this.doctorId,
    required this.patientId,
    required this.rating,
    this.comment,
    required this.createdAt,
  });

  factory DoctorReviewModel.fromJson(Map<String, dynamic> json) {
    final rawRating = json[SupabaseFieldsConstants.rating];
    return DoctorReviewModel(
      reviewId: json[SupabaseFieldsConstants.id]?.toString() ?? '',
      appointmentId:
          json[SupabaseFieldsConstants.appointmentId]?.toString() ?? '',
      doctorId: json[SupabaseFieldsConstants.doctorId] is int
          ? json[SupabaseFieldsConstants.doctorId] as int
          : int.tryParse(
                  json[SupabaseFieldsConstants.doctorId]?.toString() ?? '') ??
              0,
      patientId: json[SupabaseFieldsConstants.patientId]?.toString() ?? '',
      rating: rawRating is int
          ? rawRating
          : int.tryParse(rawRating?.toString() ?? '') ?? 0,
      comment: json[SupabaseFieldsConstants.comment]?.toString(),
      createdAt: json[SupabaseFieldsConstants.createdAt] == null
          ? DateTime.now()
          : DateTime.tryParse(
                  json[SupabaseFieldsConstants.createdAt].toString()) ??
              DateTime.now(),
    );
  }

  String get displayComment {
    final value = comment?.trim() ?? '';
    return value.isEmpty ? ManagerReviewDefaults.noCommentText : value;
  }
}

/// Kept here so the model does not depend on localization at parse time.
abstract class ManagerReviewDefaults {
  static const String noCommentText = '—';
}
