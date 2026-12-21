import 'package:tender/config/constants/supabase_fields_constants.dart';

class MessageModel {
  final String message;
  final bool isSender;

  MessageModel({required this.message, required this.isSender});

  factory MessageModel.fromJson(Map<String, dynamic> json, String currentUid) {
    final senderId = json[SupabaseFieldsConstants.senderId]?.toString() ?? '';
    return MessageModel(
      message: json[SupabaseFieldsConstants.content]?.toString() ?? '',
      isSender: senderId == currentUid,
    );
  }
}
