import 'package:tender/config/constants/supabase_fields_constants.dart';

class AvailableTimesModel {
  DateTime availableDate;
  List<String> availableTimes;
  List<String> supportedAvailableTimes;

  AvailableTimesModel({
    required this.availableDate,
    required this.availableTimes,
    List<String>? supportedAvailableTimes,
  }) : supportedAvailableTimes = supportedAvailableTimes ?? <String>[];

  AvailableTimesModel.fromJson(Map<String, dynamic> json)
      : availableDate = DateTime.parse(
            json[SupabaseFieldsConstants.availableDate] as String),
        availableTimes = _stringList(
            json[SupabaseFieldsConstants.availableTime]),
        supportedAvailableTimes = _stringList(
            json[SupabaseFieldsConstants.supportedAvailableTime]);

  static List<String> _stringList(dynamic value) {
    if (value == null) return <String>[];
    if (value is List) {
      return value.map((e) => e.toString()).toList();
    }
    return <String>[];
  }
}
