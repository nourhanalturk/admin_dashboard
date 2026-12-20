import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/cache/app_cache.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/features/messages/domain/di/di.dart';
import 'package:tender/features/messages/presentation/controller/messages_controller.dart';
import 'package:tender/features/messages/presentation/view/widget/message_item.dart';

class MessagesView extends StatelessWidget {
  const MessagesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ManagerColors.mintSurface,
      body: GetBuilder<MessagesController>(
        builder: (controller) => Column(
          children: [
            Container(
              height: ManagerHeight.h50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: ManagerColors.mintPrimary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(ManagerRadius.r25),
                  bottomRight: Radius.circular(ManagerRadius.r25),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      disposeMessages();
                      Get.back();
                    },
                    icon: Icon(
                      ManagerIcons.arrowBackIos,
                      color: ManagerColors.white,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      CacheData.patientName,
                      style: getBoldTextStyle(
                        fontSize: ManagerFontSize.s18,
                        color: ManagerColors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: controller.messages.isEmpty
                  ? Center(
                      child: GlassCard(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              ManagerIcons.chat,
                              size: ManagerFontSize.s40,
                              color: ManagerColors.mintDisabled,
                            ),
                            SizedBox(height: ManagerHeight.h8),
                            Text(
                              ManagerStrings.noMessagesYet,
                              style: getRegularTextStyle(
                                fontSize: ManagerFontSize.s14,
                                color: ManagerColors.mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.all(ManagerWidth.w12),
                      itemCount: controller.messages.length,
                      itemBuilder: (context, index) {
                        final model = controller.messages[index];
                        return messageItem(
                          isSender: model.isSender,
                          message: model.message,
                        );
                      },
                    ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ManagerWidth.w12,
                vertical: ManagerHeight.h8,
              ),
              decoration: BoxDecoration(
                color: ManagerColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(ManagerRadius.r20),
                  topRight: Radius.circular(ManagerRadius.r20),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller.messageController,
                      decoration: InputDecoration(
                        hintText: ManagerStrings.typeMessage,
                        filled: true,
                        fillColor: ManagerColors.mintSurface,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(ManagerRadius.r12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: ManagerWidth.w8),
                  CircleAvatar(
                    backgroundColor: ManagerColors.mintPrimary,
                    child: IconButton(
                      onPressed: controller.sendMessage,
                      icon: Icon(
                        ManagerIcons.send,
                        color: ManagerColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
