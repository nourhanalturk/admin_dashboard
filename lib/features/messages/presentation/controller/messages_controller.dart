import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/config/constants/supabase_tables_constants.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/cache/app_cache.dart';
import 'package:tender/core/resources/manager_status.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/storage/local/doctor_session.dart';
import 'package:tender/features/messages/domain/model/message_model.dart';
import 'package:tender/core/widgets/app_snackbar.dart';

class MessagesController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  late String chatUid;
  List<MessageModel> messages = [];

  RealtimeChannel? _channel;

  int get doctorId => DoctorSession.doctorId;

  Future<void> fetchMessages() async {
    chatUid = CacheData.chatUid;
    try {
      final response = await supabase
          .from(SupabaseTableConstants.messages)
          .select()
          .eq(SupabaseFieldsConstants.chatId, chatUid)
          .order(SupabaseFieldsConstants.createdAt, ascending: true);
      messages = (response as List<dynamic>)
          .map((msg) =>
              MessageModel.fromJson(msg as Map<String, dynamic>, '$doctorId'))
          .toList();
    } catch (e) {
      messages = [];
      AppSnackbar.show(ManagerStrings.errorOccurred, e.toString());
    }
    update();
  }

  Future<void> sendMessage() async {
    final messageText = messageController.text.trim();
    if (messageText.isEmpty) return;
    if (chatUid.isEmpty) {
      AppSnackbar.show(ManagerStrings.errorOccurred, ManagerStrings.chatIdMissing);
      return;
    }
    if (messageText.length > ManagerValues.maxMessageLength) {
      AppSnackbar.show(ManagerStrings.errorOccurred, ManagerStrings.messageTooLong);
      return;
    }

    final timestamp = DateTime.now().toIso8601String();
    try {
      await supabase.from(SupabaseTableConstants.messages).insert({
        SupabaseFieldsConstants.chatId: chatUid,
        SupabaseFieldsConstants.senderId: doctorId,
        SupabaseFieldsConstants.senderType: ManagerStatus.senderDoctor,
        SupabaseFieldsConstants.content: messageText,
        SupabaseFieldsConstants.createdAt: timestamp,
      });
      await supabase.from(SupabaseTableConstants.allChats).update({
        SupabaseFieldsConstants.lastMessage: messageText,
        SupabaseFieldsConstants.updatedAt: timestamp,
      }).eq(SupabaseFieldsConstants.chatId, chatUid);
      messageController.clear();
    } catch (e) {
      AppSnackbar.show(ManagerStrings.errorOccurred, e.toString());
    }
  }

  void listenToNewMessages() {
    chatUid = CacheData.chatUid;
    _channel = supabase.channel('messages_$chatUid');
    _channel!.on(
      RealtimeListenTypes.postgresChanges,
      ChannelFilter(
        event: 'INSERT',
        schema: 'public',
        table: SupabaseTableConstants.messages,
        filter: '${SupabaseFieldsConstants.chatId}=eq.$chatUid',
      ),
      (payload, [ref]) {
        final newData = payload['new'];
        if (newData == null) return;
        messages.add(MessageModel.fromJson(
            Map<String, dynamic>.from(newData as Map), '$doctorId'));
        update();
      },
    ).subscribe();
  }

  @override
  void onClose() {
    _channel?.unsubscribe();
    messageController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    fetchMessages();
    listenToNewMessages();
    super.onInit();
  }
}
