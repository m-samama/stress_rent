import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stress_rant/feature/chat/controller/change_chat_controller.dart';
import 'package:stress_rant/feature/chat/controller/data_controller.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/profile/controller/change_profile_controller.dart';

import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../core/components/custom_text.dart';
import '../../../core/helper/responsive_helper.dart';
import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/utils/app_colors.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});

  final changeHomeController = Get.find<ChangeChatController>();
  final preferencesHelper = SharedPreferencesHelper();
  final dataController = Get.put(DataController());
  final controller = Get.find<ChangeProfileController>();

  Future<WebSocketChannel> connectWebSocket() async {
    // ignore: unused_local_variable
    final token = preferencesHelper.getString('userToken');

    final channel = WebSocketChannel.connect(Uri.parse('ws://10.0.20.16:4014'));
    print('[TEST] WebSocket connected, sending joinApp');

    return channel;
  }

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    return FutureBuilder<WebSocketChannel>(
      future: connectWebSocket(),
      builder: (context, snapshot) {
        return Scaffold(
          backgroundColor: Color(0xffF0F9FF),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: AppColors.primaryColor),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 60.h,
                      ),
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
                                changeHomeController.updateIndex(1);
                              },
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  Notificationpost()));
                                    },
                                    child: Image.asset(
                                      "assets/image/bell.png",
                                      height: 25.h,
                                      width: 25.w,
                                    ),
                                  ),
                                  // SizedBox(
                                  //   width: 8.w,
                                  // ),
                                  // GestureDetector(
                                  //   onTap: () {
                                  //     Navigator.push(
                                  //         context,
                                  //         MaterialPageRoute(
                                  //             builder: (context) =>
                                  //                 ProfileScreen()));
                                  //   },
                                  //   child: Image.asset(
                                  //     "assets/image/Icon (Stroke).png",
                                  //     height: 25.h,
                                  //     width: 25.w,
                                  //   ),
                                  // ),
                                  // SizedBox(
                                  //   width: 8.w,
                                  // ),
                                  // GestureDetector(
                                  //   onTap: () {
                                  //     controller.updateIndex(2);
                                  //     // Navigator.push(
                                  //     //     context,
                                  //     //     MaterialPageRoute(
                                  //     //         builder: (context) =>
                                  //     //             SettingScreen()));
                                  //   },
                                  //   child: Image.asset(
                                  //     "assets/icons/setting.png",
                                  //     height: 25.h,
                                  //     width: 25.w,
                                  //   ),
                                  // ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                //* Other actions

                SizedBox(
                  height: 250.h,
                ),
                Text(
                  "Coming Soon",
                  style: TextStyle(fontSize: 20, color: Colors.grey),
                ),

                // //* Unseen Message
                // ListView.builder(
                //     padding: EdgeInsets.zero,
                //     itemCount: 5,
                //     shrinkWrap: true,
                //     itemBuilder: (context, index) {
                //       return GestureDetector(
                //         onTap: () {
                //           Get.to(
                //             // ChatDetailScreen(
                //             ChatDetailScreen(
                //                 // receiverId: '686b6bce3cbc0a1623a9e257',
                //                 ),
                //           );
                //         },
                //         child: Container(
                //           margin:
                //               EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                //           padding:
                //               EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                //           decoration: BoxDecoration(
                //               color: Colors.white,
                //               borderRadius: BorderRadius.circular(10.r),
                //               boxShadow: [
                //                 BoxShadow(
                //                   color: Colors.black
                //                       .withValues(alpha: 0.1), //* Shadow color
                //                   spreadRadius:
                //                       2, //* How much the shadow spreads
                //                   blurRadius: 4, //* How blurry the shadow is
                //                   offset: Offset(0, 1), //* Position: X, Y
                //                 ),
                //               ]),
                //           child: ListTile(
                //             contentPadding: EdgeInsets.symmetric(
                //               horizontal: 6,
                //             ),
                //             leading:
                //                 Image.asset("assets/image/chat_profile_1.png"),
                //             title: CustomText(
                //               text: "Gloria3",
                //               fontSize: 20.sp,
                //               fontWeight: FontWeight.w700,
                //               color: Color(0xff29605E),
                //             ),
                //             subtitle: Column(
                //               mainAxisAlignment: MainAxisAlignment.start,
                //               crossAxisAlignment: CrossAxisAlignment.start,
                //               children: [
                //                 SizedBox(
                //                   height: 8.h,
                //                 ),
                //                 CustomText(
                //                   text: "+4 New Messages",
                //                   fontSize: 14.sp,
                //                   fontWeight: FontWeight.w600,
                //                   color: Color(0xff29605E),
                //                 ),
                //               ],
                //             ),
                //             trailing: Column(
                //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //               children: [
                //                 PopupMenuButton<String>(
                //                   color: Colors.white,
                //                   offset: Offset(-20, 0),
                //                   onSelected: (value) {
                //                     //* Handle menu item selection
                //                     if (value == "Pin") {
                //                       debugPrint("Pin Clicked");
                //                     } else if (value == "Mute") {
                //                       debugPrint("Mute Clicked");
                //                     } else if (value == "Delete") {
                //                       debugPrint("Delete Clicked");
                //                     } else if (value == "Flag") {
                //                       debugPrint("Flag Clicked");
                //                     }
                //                   },
                //                   itemBuilder: (context) => [
                //                     PopupMenuItem(
                //                       padding: EdgeInsets.only(left: 16),
                //                       value: "Pin",
                //                       child: Text("Pin"),
                //                     ),
                //                     PopupMenuItem(
                //                       padding: EdgeInsets.only(left: 16),
                //                       value: "Mute",
                //                       child: Text("Mute"),
                //                     ),
                //                     PopupMenuItem(
                //                       padding: EdgeInsets.only(left: 16),
                //                       value: "Delete",
                //                       child: Text(
                //                         "Delete",
                //                         style: TextStyle(color: Colors.red),
                //                       ),
                //                     ),
                //                     PopupMenuItem(
                //                       padding: EdgeInsets.only(left: 16),
                //                       value: "Flag",
                //                       child: Text(
                //                         "Flag",
                //                         style: TextStyle(color: Colors.red),
                //                       ),
                //                     ),
                //                   ],
                //                   child:
                //                       Icon(Icons.more_vert), // 3-dot menu icon
                //                 ),
                //                 CustomText(
                //                   text: "5m",
                //                   fontSize: 14.sp,
                //                   fontWeight: FontWeight.w400,
                //                   color:
                //                       Color(0xff000000).withValues(alpha: 0.60),
                //                 ),
                //               ],
                //             ),
                //           ),
                //         ),
                //       );
                //     }),

                SizedBox(
                  height: 70.h,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget seenMessage(String? name, String? imageName, String? message) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: Color(0xffBEC0C6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2), // Shadow color
            spreadRadius: 1,
            blurRadius: 6,
            offset: Offset(0, 3), // Only bottom shadow
          ),
        ],
      ),
      child: ListTile(
        leading: Image.asset(imageName ?? "assets/image/chat_profile_2.png"),
        title: CustomText(
          text: name ?? "hop785",
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
          color: Color(0xff29605E),
        ),
        subtitle: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(children: [
                TextSpan(
                  text: message ??
                      "Hey Jake! Did you finish The Night Circus yet? I’d love to hear your thoughts\n",
                  style: GoogleFonts.dmSans(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff000000).withValues(alpha: 0.60),
                  ),
                ),
                TextSpan(
                  text: "\nSeen",
                  style: GoogleFonts.dmSans(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff29605E),
                  ),
                )
              ]),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PopupMenuButton<String>(
              color: Colors.white,
              offset: Offset(-20, 0),
              onSelected: (value) {
                // Handle menu item selection
                if (value == "Pin") {
                  print("Pin Clicked");
                } else if (value == "Mute") {
                  print("Mute Clicked");
                } else if (value == "Delete") {
                  print("Delete Clicked");
                } else if (value == "Flag") {
                  print("Flag Clicked");
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  padding: EdgeInsets.only(left: 16),
                  value: "Pin",
                  child: Text("Pin"),
                ),
                PopupMenuItem(
                  padding: EdgeInsets.only(left: 16),
                  value: "Mute",
                  child: Text("Mute"),
                ),
                PopupMenuItem(
                  padding: EdgeInsets.only(left: 16),
                  value: "Delete",
                  child: Text(
                    "Delete",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
                PopupMenuItem(
                  padding: EdgeInsets.only(left: 16),
                  value: "Flag",
                  child: Text(
                    "Flag",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
              child: Icon(Icons.more_vert), // 3-dot menu icon
            ),
            CustomText(
              text: "30m",
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff000000).withValues(alpha: 0.60),
            ),
          ],
        ),
      ),
    );
  }
}

/*

 */

/*

 */
