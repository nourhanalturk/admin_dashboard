import 'package:tender/config/constants/supabase_fields_constants.dart';

/// One doctor allocation row joined with its funding source.
///
/// The dashboard reads these rows with the embedded `support_funds` relation
/// so the doctor can see which organization funded the support, how many hours
/// and how much money were allocated/used/remaining.
class SupportAllocationModel {
  final String? id;
  final String? fundId;
  final String fundName;
  final String sponsor;
  final String currency;
  final double fundTotalAmount;
  final double fundRemainingAmount;
  final int allocatedHours;
  final int usedHours;
  final double allocatedAmount;
  final double usedAmount;

  const SupportAllocationModel({
    this.id,
    this.fundId,
    this.fundName = '',
    this.sponsor = '',
    this.currency = '',
    this.fundTotalAmount = 0,
    this.fundRemainingAmount = 0,
    required this.allocatedHours,
    required this.usedHours,
    this.allocatedAmount = 0,
    this.usedAmount = 0,
  });

  int get remainingHours {
    final remaining = allocatedHours - usedHours;
    return remaining < 0 ? 0 : remaining;
  }

  double get remainingAmount {
    final remaining = allocatedAmount - usedAmount;
    return remaining < 0 ? 0 : remaining;
  }

  bool get hasAllocation => allocatedHours > 0 || usedHours > 0;

  bool get hasFundInfo => fundName.isNotEmpty || sponsor.isNotEmpty;

  factory SupportAllocationModel.fromJson(Map<String, dynamic> json) {
    final embeddedFund = json[SupabaseFieldsConstants.supportFunds];
    Map<String, dynamic>? fund;
    if (embeddedFund is Map) {
      fund = Map<String, dynamic>.from(embeddedFund);
    } else if (embeddedFund is List &&
        embeddedFund.isNotEmpty &&
        embeddedFund.first is Map) {
      fund = Map<String, dynamic>.from(embeddedFund.first as Map);
    }

    return SupportAllocationModel(
      id: json[SupabaseFieldsConstants.id]?.toString(),
      fundId: json[SupabaseFieldsConstants.fundId]?.toString(),
      fundName: fund?[SupabaseFieldsConstants.fundName]?.toString() ?? '',
      sponsor: fund?[SupabaseFieldsConstants.sponsor]?.toString() ?? '',
      currency: fund?[SupabaseFieldsConstants.currency]?.toString() ?? '',
      fundTotalAmount: _parseDouble(fund?[SupabaseFieldsConstants.totalAmount]),
      fundRemainingAmount:
          _parseDouble(fund?[SupabaseFieldsConstants.remainingAmount]),
      allocatedHours: _parseInt(json[SupabaseFieldsConstants.allocatedHours]),
      usedHours: _parseInt(json[SupabaseFieldsConstants.usedHours]),
      allocatedAmount:
          _parseDouble(json[SupabaseFieldsConstants.allocatedAmount]),
      usedAmount: _parseDouble(json[SupabaseFieldsConstants.usedAmount]),
    );
  }

  /// Totals used by the compact dashboard cards.
  static SupportAllocationModel aggregate(List<SupportAllocationModel> rows) {
    return SupportAllocationModel(
      allocatedHours:
          rows.fold<int>(0, (sum, row) => sum + row.allocatedHours),
      usedHours: rows.fold<int>(0, (sum, row) => sum + row.usedHours),
      allocatedAmount:
          rows.fold<double>(0, (sum, row) => sum + row.allocatedAmount),
      usedAmount: rows.fold<double>(0, (sum, row) => sum + row.usedAmount),
    );
  }

  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double _parseDouble(dynamic value) {
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}
