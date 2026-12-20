/// Shared status/domain values between the patient app and the doctor dashboard.
class ManagerStatus {
  /// Appointment statuses
  static const String pending = 'pending';
  static const String confirmed = 'confirmed';
  static const String done = 'done';
  static const String completed = 'completed';
  static const String canceled = 'canceled';
  static const String cancelled = 'cancelled';

  /// Consultation types
  static const String paid = 'paid';
  static const String supported = 'supported';

  /// Support request statuses
  static const String supportNotRequired = 'not_required';
  static const String supportPending = 'pending';
  static const String supportApproved = 'approved';
  static const String supportRejected = 'rejected';

  /// Chat sender type
  static const String senderDoctor = 'doctor';

  /// Allocation/fund status
  static const String active = 'active';

  /// List filters
  static const String filterAll = 'all';
  static const String filterUpcoming = 'upcoming';
  static const String filterPast = 'past';
  static const String filterSupported = 'supported';

  /// Review scale
  static const int minRating = 1;
  static const int maxRating = 5;
  static const int firstStarIndex = 0;

  static bool isCompleted(String? status) {
    final value = status?.trim().toLowerCase() ?? '';
    return value == done || value == completed;
  }

  static bool isCancelled(String? status) {
    final value = status?.trim().toLowerCase() ?? '';
    return value == canceled || value == cancelled;
  }

  static bool isUpcoming(String? status) {
    return !isCompleted(status) && !isCancelled(status);
  }

  static bool isSupported(String? consultationType) {
    return consultationType?.trim().toLowerCase() == supported;
  }
}
