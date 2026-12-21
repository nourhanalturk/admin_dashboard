import '../../../../config/constants/supabase_fields_constants.dart';

class PatientMedicalRecordsModel {
  String? diseaseName;
  String? description;
  String? doctorName;
  String? reportDate;
  String? medicineNames;
  List<dynamic>? imageUrls;
  String? recordFor;

  PatientMedicalRecordsModel({
    this.diseaseName,
    this.description,
    this.doctorName,
    this.reportDate,
    this.medicineNames,
    this.imageUrls,
    this.recordFor,
  });

  factory PatientMedicalRecordsModel.fromJson(Map<String, dynamic> json) {
    return PatientMedicalRecordsModel(
      diseaseName: json[SupabaseFieldsConstants.diseaseName]?.toString(),
      description: json[SupabaseFieldsConstants.description]?.toString(),
      doctorName: json[SupabaseFieldsConstants.doctorName]?.toString(),
      reportDate: json[SupabaseFieldsConstants.reportDate]?.toString(),
      medicineNames: json[SupabaseFieldsConstants.medicineNames]?.toString(),
      imageUrls: json[SupabaseFieldsConstants.imageUrls] is List
          ? json[SupabaseFieldsConstants.imageUrls] as List<dynamic>
          : null,
      recordFor: json[SupabaseFieldsConstants.recordFor]?.toString(),
    );
  }


}