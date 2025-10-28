import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/common_widgets/custom_text.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';

class Notificationpost extends StatefulWidget {
  const Notificationpost({super.key});

  @override
  State<Notificationpost> createState() => _NotificationpostState();
}

class _NotificationpostState extends State<Notificationpost> {
  final changeHomeController = Get.find<ChangeHomeController>();

  final List<bool> _isRead =
      List.generate(notifications.length, (index) => false);

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        titleSpacing: 16,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              "assets/image/stress_rant_home.png",
              width: 136.w,
              height: responsiveHelper.responsiveHeight(),
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.only(top: 30.h),
              child: Row(
                children: [
                  // GestureDetector(
                  //   onTap: () {
                  //     changeHomeController.updateIndex(1);
                  //   },
                  //   child: Image.asset(
                  //     "assets/image/Nyleena Bio (1) 1.png",
                  //     height: 50.h,
                  //     width: 50.w,
                  //   ),
                  // ),
                  // SizedBox(width: 8.w),
                  Image.asset(
                    "assets/image/bell.png",
                    height: 35.h,
                    width: 35.w,
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: () {
                      changeHomeController.updateIndex(1);
                    },
                    child: Image.asset(
                      "assets/icons/search_icon.png",
                      height: 26.h,
                      width: 26.w,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Image.asset(
                    'assets/image/arrownon.png',
                    width: 18,
                    height: 18,
                  ),
                ),
                gapW12,
                Expanded(
                  child: Center(
                    child: CustomText(
                      txt: "Notification",
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 250.h,
          ),
          Text(
            "Coming Soon",
            style: TextStyle(fontSize: 20, color: Colors.grey),
          ),
          // Expanded(
          //   child: ListView.builder(
          //     padding: EdgeInsets.zero,
          //     itemCount: notifications.length,
          //     itemBuilder: (context, index) {
          //       final item = notifications[index];
          //       final bgColor =
          //           _isRead[index] ? Colors.white : const Color(0xFF86C5D8);

          //       return GestureDetector(
          //         onTap: () {
          //           setState(() {
          //             _isRead[index] = true;
          //           });
          //         },
          //         child: Container(
          //           width: double.infinity,
          //           color: bgColor,
          //           child: Column(
          //             mainAxisSize: MainAxisSize.min,
          //             children: [
          //               Padding(
          //                 padding: const EdgeInsets.symmetric(
          //                     horizontal: 12, vertical: 8),
          //                 child: Row(
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   mainAxisAlignment: MainAxisAlignment.start,
          //                   children: [
          //                     Expanded(
          //                       child: CustomText(
          //                         align: TextAlign.left,
          //                         txt: item.message,
          //                         fontSize: 14,
          //                         color: Colors.black,
          //                       ),
          //                     ),
          //                     Text(
          //                       item.time,
          //                       style: const TextStyle(
          //                         fontSize: 12,
          //                         color: Colors.black,
          //                       ),
          //                     ),
          //                   ],
          //                 ),
          //               ),

          //               /// Divider (touches top & bottom cleanly)
          //               if (index < notifications.length - 1)
          //                 const Divider(
          //                   color: Colors.black12,
          //                   thickness: 1,
          //                   height: 0, // ✅ removes the gap between items
          //                 ),
          //             ],
          //           ),
          //         ),
          //       );
          //     },
          //   ),
          // )
        ],
      ),
    );
  }
}

class NotificationItem {
  final String message;
  final String time;

  NotificationItem({required this.message, required this.time});
}

final List<NotificationItem> notifications = [
  NotificationItem(
      message: "Ashlie23 is feeling sad, cheer her up!", time: "6m"),
  NotificationItem(message: "You have a new message from gemmieZ!", time: "9m"),
  NotificationItem(message: "You have 5 new followers!", time: "2h"),
  NotificationItem(
      message: "Ashlie23 is feeling sad, cheer her up!", time: "4h"),
  NotificationItem(message: "You have a new message from gemmieZ!", time: "5h"),
  NotificationItem(message: "You have 5 new followers!", time: "6h"),
  NotificationItem(
      message: "Ashlie23 is feeling sad, cheer her up!", time: "8h"),
];
