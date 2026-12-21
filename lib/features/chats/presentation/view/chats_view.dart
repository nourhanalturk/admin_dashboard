import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/dashboard_section_header.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/features/chats/domain/model/chat_with_patient_model.dart';
import 'package:tender/features/chats/presentation/view/widget/shimmer_chat_item.dart';

import '../controller/chats_controller.dart';

class ChatsView extends StatelessWidget {
  const ChatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatsController>(
      builder: (controller) => ListView(
        children: [
          DashboardSectionHeader(
            title: ManagerStrings.chat,
            subtitle: ManagerStrings.chatSubtitle,
          ),
          SizedBox(height: ManagerHeight.h16),
          if (controller.isLoading)
            ...List.generate(
              ManagerValues.shimmerItems,
              (_) => Padding(
                padding: EdgeInsets.only(bottom: ManagerHeight.h12),
                child: const ShimmerChatItem(),
              ),
            )
          else if (controller.combinedChats.isEmpty)
            GlassCard(
              child: Column(
                children: [
                  Icon(
                    ManagerIcons.person,
                    size: ManagerFontSize.s40,
                    color: ManagerColors.mintDisabled,
                  ),
                  SizedBox(height: ManagerHeight.h12),
                  Text(
                    ManagerStrings.noMessagesYet,
                    style: getRegularTextStyle(
                      fontSize: ManagerFontSize.s16,
                      color: ManagerColors.mutedText,
                    ),
                  ),
                ],
              ),
            )
          else
            ...controller.combinedChats.map(
              (chat) => _chatCard(context, controller, chat),
            ),
        ],
      ),
    );
  }

  Widget _chatCard(
    BuildContext context,
    ChatsController controller,
    ChatWithPatient chat,
  ) {
    final patient = chat.patient;
    final imageUrl = patient.image?.toString() ?? '';
    final name = patient.fullName?.toString().trim() ?? '';
    final preview = chat.chat.lastMessage?.toString().trim() ?? '';

    return Padding(
      padding: EdgeInsets.only(bottom: ManagerHeight.h12),
      child: GlassCard(
        padding: EdgeInsets.all(ManagerHeight.h12),
        child: InkWell(
          onTap: () => controller.navigateToMessages(
            chat.chat.chatId?.toString() ?? '',
            name.isEmpty ? ManagerStrings.patientName : name,
          ),
          borderRadius: BorderRadius.circular(ManagerRadius.r20),
          child: Row(
            children: [
              CircleAvatar(
                radius: ManagerRadius.r25,
                backgroundColor: ManagerColors.mintMist,
                backgroundImage:
                    imageUrl.isEmpty ? null : NetworkImage(imageUrl),
                child: imageUrl.isEmpty
                    ? Icon(
                        ManagerIcons.person,
                        color: ManagerColors.mintPrimary,
                      )
                    : null,
              ),
              SizedBox(width: ManagerWidth.w12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.isEmpty ? ManagerStrings.patientName : name,
                      style: getBoldTextStyle(
                        fontSize: ManagerFontSize.s16,
                        color: ManagerColors.mintInk,
                      ),
                    ),
                    SizedBox(height: ManagerHeight.h4),
                    Text(
                      preview.length > ManagerValues.chatPreviewLength
                          ? '${preview.substring(0, ManagerValues.chatPreviewLength)}...'
                          : preview,
                      style: getRegularTextStyle(
                        fontSize: ManagerFontSize.s12,
                        color: ManagerColors.mutedText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                ManagerIcons.arrowForwardIos,
                color: ManagerColors.mintPrimary,
                size: ManagerFontSize.s16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
