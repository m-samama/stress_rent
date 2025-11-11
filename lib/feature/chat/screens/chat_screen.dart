import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/chat/controller/get_chat_controller.dart';
import 'package:stress_rant/feature/chat/screens/chat_detail_screen.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/helper/responsive_helper.dart';
import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/utils/app_colors.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});

  final preferencesHelper = SharedPreferencesHelper();
  final conversationController = Get.put(ConversationController());

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 Header Section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: AppColors.primaryColor),
              child: Column(
                children: [
                  SizedBox(height: 60.h),
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 20.0, left: 16, right: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          "assets/image/stress_rant_home.png",
                          width: 136.w,
                          height: responsiveHelper.responsiveHeight(),
                          fit: BoxFit.cover,
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => Notificationpost());
                          },
                          child: Image.asset(
                            "assets/image/bell.png",
                            height: 25.h,
                            width: 25.w,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Conversations List
            Obx(() {
              if (conversationController.isLoading.value) {
                return const Center(
                    child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator()));
              } else if (conversationController.errorMessage.isNotEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      conversationController.errorMessage.value,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                );
              } else if (conversationController.conversations.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("No conversations found"),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: conversationController.conversations.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final convo = conversationController.conversations[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(ChatDetailScreen(
                        receiverId: convo.otherUserId,
                        receiverName: convo.otherUserUsername,
                      ));
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 2,
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 6),
                        leading: convo.otherUserAvatar != null
                            ? CircleAvatar(
                                backgroundImage:
                                    NetworkImage(convo.otherUserAvatar!),
                                radius: 24,
                              )
                            : Image.asset("assets/image/chat_profile_1.png"),
                        title: CustomText(
                          text: convo.otherUserUsername,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff29605E),
                        ),
                        subtitle: Padding(
                          padding: EdgeInsets.only(top: 8.h),
                          child: CustomText(
                            text: convo.unreadCount > 0
                                ? "+${convo.unreadCount} New Messages"
                                : (convo.lastMessage ?? "No messages yet"),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff29605E),
                          ),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            PopupMenuButton<String>(
                              color: Colors.white,
                              offset: const Offset(-20, 0),
                              onSelected: (value) {
                                debugPrint("$value Clicked");
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: "Pin",
                                  child: Text("Pin"),
                                ),
                                const PopupMenuItem(
                                  value: "Mute",
                                  child: Text("Mute"),
                                ),
                                const PopupMenuItem(
                                  value: "Delete",
                                  child: Text(
                                    "Delete",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: "Flag",
                                  child: Text(
                                    "Flag",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                              child: const Icon(Icons.more_vert),
                            ),
                            CustomText(
                              text: "5m",
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff000000).withOpacity(0.60),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }),

            SizedBox(height: 70.h),
          ],
        ),
      ),
    );
  }
}
