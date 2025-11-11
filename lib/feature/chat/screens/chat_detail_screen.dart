import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/feature/chat/controller/change_chat_controller.dart';
import 'package:stress_rant/feature/chat/controller/data_controller.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/profile/screens/setting_screen.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class ChatDetailScreen extends StatelessWidget {
  ChatDetailScreen({super.key, required String receiverId, required String receiverName});

  final changeHomeController = Get.find<ChangeChatController>();
  final preferencesHelper = SharedPreferencesHelper();
  final dataController = Get.put(DataController());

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
          appBar: AppBar(
            backgroundColor: AppColors.primaryColor,
            elevation: 0,
            titleSpacing: 16,
            automaticallyImplyLeading: false,
            toolbarHeight: 100.h,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Left Logo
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
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Notificationpost()));
                          // changeHomeController.updateIndex(1);
                        },
                        child: Image.asset(
                          "assets/image/bell.png",
                          height: 35.h,
                          width: 35.w,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: () {
                          changeHomeController.updateIndex(1);
                        },
                        child: Image.asset(
                          "assets/image/Icon (Stroke).png",
                          height: 50.h,
                          width: 50.w,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SettingScreen()));
                          // changeHomeController.updateIndex(1);
                        },
                        child: Image.asset(
                          "assets/image/Vectorsetting.png",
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
              // Top Bar
              // Container(
              //   width: double.infinity,
              //   decoration: BoxDecoration(color: AppColors.primaryColor),
              //   child: Column(
              //     children: [
              //       SizedBox(height: 60.h),
              //       Padding(
              //         padding: const EdgeInsets.only(
              //             bottom: 20.0, left: 16, right: 16),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //           children: [
              //             Image.asset(
              //               "assets/image/stress_rant_home.png",
              //               width: 136.w,
              //               height: responsiveHelper.responsiveHeight(),
              //               fit: BoxFit.cover,
              //             ),
              //             GestureDetector(
              //               onTap: () {
              //                 changeHomeController.updateIndex(1);
              //               },
              //               child: Row(
              //                 children: [
              //                   Image.asset("assets/icons/search_icon.png",
              //                       height: 25.h, width: 25.w),
              //                   SizedBox(width: 8.w),
              //                   Image.asset("assets/icons/setting.png",
              //                       height: 25.h, width: 25.w),
              //                 ],
              //               ),
              //             )
              //           ],
              //         ),
              //       ),
              //     ],
              //   ),
              // ),

              // Profile Section
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
                child: Column(
                  children: [
                    // const CircleAvatar(
                    //   radius: 35,
                    //   backgroundImage:
                    //       NetworkImage("https://i.pravatar.cc/150?img=3"),
                    // ),

                    Row(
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
                        Expanded(
                          child: Align(
                            alignment: Alignment.center,
                            child: Image.asset(
                              "assets/image/Ellipse 12.png",
                              height: 65,
                              width: 65,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),
                    Text(
                      "Gjgn!health1",
                      style: GoogleFonts.dmSans(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColordark,
                      ),
                    ),
                    const SizedBox(height: 4),

                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xffbde6eb),
                        borderRadius: BorderRadius.all(Radius.circular(6)),
                      ),
                      child: Text(
                        "View Profile",
                        style: GoogleFonts.dmSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
              ),

              // Chat Section
              Expanded(
                child: ListView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  children: const [
                    ChatBubble2(
                      text:
                          "Oh, no biggie! I just wanted to check in to see how you are feeling. We've been missing you!",
                      isMe: true,
                    ),
                    ChatTimestamp(time: "6:00 AM"),
                    ChatBubble(
                      text:
                          "The ECON class I’m taking has been very taxing. I haven’t even been able to even have time to just take a breathe, but I will try my best to catch up with you soon",
                      isMe: false,
                    ),
                    ChatBubble(
                      text:
                          "Hey! So sorry I have not been available to chat lately. My time has been over taken with studying and family stuff. I will try to check in with everyone a bit more this week!",
                      isMe: false,
                    ),
                    ChatTimestamp(time: "5:35 AM"),
                    ChatBubble2(
                      text: "Hi!",
                      isMe: true,
                    ),
                  ],
                ),
              ),

              // Input Field
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 10),
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.black12)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "Type Message...",
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: const Color(0xff4fb8d1),
                      child: Image.asset(
                        'assets/image/msg.png',
                        width: 18,
                        height: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String text;
  final bool isMe;

  const ChatBubble({super.key, required this.text, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xff8bd3dd) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: isMe ? const Radius.circular(12) : Radius.zero,
            bottomRight: isMe ? Radius.zero : const Radius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}

class ChatBubble2 extends StatelessWidget {
  final String text;
  final bool isMe;

  const ChatBubble2({super.key, required this.text, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xff8bd3dd) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: isMe ? const Radius.circular(12) : Radius.zero,
            bottomRight: isMe ? Radius.zero : const Radius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class ChatTimestamp extends StatelessWidget {
  final String time;

  const ChatTimestamp({super.key, required this.time});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          time,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}

// class ChatDetailScreen extends StatefulWidget {
//   final String receiverId;
//   final String? userName;
//   final String? image;

//   const ChatDetailScreen({
//     super.key,
//     required this.receiverId,
//     this.userName,
//     this.image,
//   });

//   @override
//   State<ChatDetailScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatDetailScreen> {
//   final TextEditingController messageController = TextEditingController();
//   final chatController = Get.find<ChatController>();

//   @override
//   void initState() {
//     super.initState();
//     chatController.joinPrivateChat(widget.receiverId);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _scrollToBottom();
//     });

//     ever<List<Message>>(chatController.allMessages, (_) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         _scrollToBottom();
//       });
//     });
//   }

//   @override
//   void dispose() {
//     chatController.allMessages.clear();
//     messageController.dispose();
//     super.dispose();
//   }

//   void _scrollToBottom() {
//     if (chatController.scrollController.hasClients) {
//       chatController.scrollController.animateTo(
//         chatController.scrollController.position.maxScrollExtent,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       //* Bottom type board color
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         scrolledUnderElevation: 0,
//         backgroundColor: Colors.white,
//         elevation: 2,
//         shadowColor: Colors.white,
//         title: Row(
//           children: [
//             Stack(
//               children: [
//                 CircleAvatar(
//                   radius: 22.r,
//                   //* Avatar Color
//                   backgroundColor: Colors.grey[300],
//                   backgroundImage: (widget.image?.isNotEmpty ?? false)
//                       ? CachedNetworkImageProvider(widget.image ??
//                           "https://i.ibb.co/HTZSdvpG/Male-Avatar.jpg")
//                       : null,
//                   child: !(widget.image?.isNotEmpty ?? false)
//                       ? Icon(Icons.person, color: Colors.white, size: 24.r)
//                       : null,
//                 ),
//                 Positioned(
//                   bottom: 0,
//                   right: 0,
//                   child: Container(
//                     width: 12.r,
//                     height: 12.r,
//                     decoration: BoxDecoration(
//                       color: chatController.isUserOnline.value
//                           ? Colors.green
//                           : Colors.grey,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.white, width: 2.r),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(width: 12.w),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CustomText(
//                   txt: widget.userName ?? "Neena",
//                   fontWeight: FontWeight.w600,
//                   fontSize: 16.sp,
//                   color: Colors.black,
//                 ),
//                 Obx(
//                   () => CustomText(
//                     txt: chatController.isUserOnline.value
//                         ? "Online"
//                         : "Offline",
//                     fontWeight: FontWeight.w400,
//                     fontSize: 12.sp,
//                     color: chatController.isUserOnline.value
//                         ? Colors.green
//                         : Colors.grey,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         centerTitle: false,
//         leading: IconButton(
//           padding: EdgeInsets.only(left: 10.w),
//           onPressed: () => Get.back(),
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//         ),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Colors.grey[100]!, Color(0xffF0F9FF)],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//                 child: Obx(() {
//                   try {
//                     if (chatController.isLoading.value) {
//                       return const Center(
//                         child: CircularProgressIndicator(
//                           color: Colors.blue,
//                           strokeWidth: 3,
//                         ),
//                       );
//                     }
//                     if (chatController.allMessages.isEmpty) {
//                       return Center(
//                         child: CustomText(
//                           txt: 'Start the conversation!',
//                           fontSize: 18.sp,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.grey[600],
//                         ),
//                       );
//                     }
//                     return ListView.builder(
//                       padding: EdgeInsets.symmetric(
//                           vertical: 15.h, horizontal: 12.w),
//                       itemCount: chatController.allMessages.length,
//                       controller: chatController.scrollController,
//                       reverse: false,
//                       itemBuilder: (context, index) {
//                         final message = chatController.allMessages[index];
//                         final senderId = message.senderId;
//                         final text = message.content;
//                         final isSentByMe = senderId != widget.receiverId;

//                         return FadeInUp(
//                           duration: const Duration(milliseconds: 300),
//                           child: Align(
//                             alignment: isSentByMe
//                                 ? Alignment.centerRight
//                                 : Alignment.centerLeft,
//                             child: Container(
//                               margin: EdgeInsets.symmetric(vertical: 6.h),
//                               child: Row(
//                                 mainAxisAlignment: isSentByMe
//                                     ? MainAxisAlignment.end
//                                     : MainAxisAlignment.start,
//                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                 children: [
//                                   if (!isSentByMe)
//                                     CircleAvatar(
//                                       radius: 16.r,
//                                       backgroundColor: Colors.grey[300],
//                                       backgroundImage:
//                                           (widget.image?.isNotEmpty ?? false)
//                                               ? CachedNetworkImageProvider(
//                                                   widget.image!)
//                                               : null,
//                                       child:
//                                           !(widget.image?.isNotEmpty ?? false)
//                                               ? Icon(Icons.person,
//                                                   size: 16.r,
//                                                   color: Colors.white)
//                                               : null,
//                                     ),
//                                   SizedBox(width: 8.w),
//                                   ConstrainedBox(
//                                     constraints: BoxConstraints(
//                                       maxWidth:
//                                           MediaQuery.of(context).size.width *
//                                               0.7,
//                                     ),
//                                     child: Container(
//                                       padding: EdgeInsets.all(12.w),
//                                       decoration: BoxDecoration(
//                                         gradient: isSentByMe
//                                             ? const LinearGradient(
//                                                 colors: [
//                                                   Color(0xff007CFC),
//                                                   Color(0xff00C4B4)
//                                                 ],
//                                                 begin: Alignment.topLeft,
//                                                 end: Alignment.bottomRight,
//                                               )
//                                             : LinearGradient(
//                                                 colors: [
//                                                   Colors.grey[300]!,
//                                                   Colors.grey[400]!
//                                                 ],
//                                                 begin: Alignment.topLeft,
//                                                 end: Alignment.bottomRight,
//                                               ),
//                                         borderRadius: isSentByMe
//                                             ? BorderRadius.only(
//                                                 topLeft: Radius.circular(16.r),
//                                                 topRight: Radius.circular(16.r),
//                                                 bottomLeft:
//                                                     Radius.circular(16.r),
//                                               )
//                                             : BorderRadius.only(
//                                                 topLeft: Radius.circular(16.r),
//                                                 topRight: Radius.circular(16.r),
//                                                 bottomRight:
//                                                     Radius.circular(16.r),
//                                               ),
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color:
//                                                 Colors.black.withOpacity(0.1),
//                                             blurRadius: 6,
//                                             offset: const Offset(0, 2),
//                                           ),
//                                         ],
//                                       ),
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           if (text.isNotEmpty)
//                                             Text(
//                                               text,
//                                               textAlign: TextAlign.start,
//                                               style: GoogleFonts.inter(
//                                                 fontSize: 14.sp,
//                                                 fontWeight: FontWeight.w400,
//                                                 color: isSentByMe
//                                                     ? Colors.white
//                                                     : Colors.black87,
//                                               ),
//                                             ),
//                                           SizedBox(height: 4.h),
//                                           Text(
//                                             "01:23",
//                                             style: GoogleFonts.inter(
//                                               fontSize: 10.sp,
//                                               color: isSentByMe
//                                                   ? Colors.white70
//                                                   : Colors.grey[600],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(width: 8.w),
//                                   if (isSentByMe)
//                                     CircleAvatar(
//                                       radius: 16.r,
//                                       backgroundColor: Colors.grey[300],
//                                       child: Icon(Icons.person,
//                                           size: 16.r, color: Colors.white),
//                                     ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     );
//                   } catch (e) {
//                     debugPrint('================>>>ListView error: $e');
//                     return Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           CustomText(
//                             txt: 'Failed to load messages',
//                             fontSize: 16.sp,
//                             color: Colors.red,
//                             fontWeight: FontWeight.w400,
//                           ),
//                           SizedBox(height: 10.h),
//                           ElevatedButton(
//                             onPressed: () => chatController
//                                 .joinPrivateChat(widget.receiverId),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: const Color(0xff007CFC),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20.r),
//                               ),
//                             ),
//                             child: CustomText(
//                               txt: 'Retry',
//                               fontSize: 14.sp,
//                               color: Colors.white,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   }
//                 }),
//               ),
//             ),
//             Obx(() => chatController.isTyping.value
//                 ? Padding(
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//                     child: Row(
//                       children: [
//                         CustomText(
//                           txt: "${widget.userName} is typing...",
//                           fontSize: 12.sp,
//                           color: Colors.grey[600],
//                           fontWeight: FontWeight.w400,
//                         ),
//                         SizedBox(width: 8.w),
//                         SizedBox(
//                           width: 20.w,
//                           height: 20.h,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 : const SizedBox.shrink()),
//             Padding(
//               padding: EdgeInsets.all(12.w),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Expanded(
//                     child: TextFormField(
//                       controller: messageController,
//                       minLines: 1,
//                       maxLines: 4,
//                       style: GoogleFonts.inter(fontSize: 14.sp),
//                       decoration: InputDecoration(
//                         hintText: 'Type a message...',
//                         hintStyle: GoogleFonts.inter(
//                           fontSize: 14.sp,
//                           color: Colors.grey[500],
//                         ),
//                         contentPadding: EdgeInsets.symmetric(
//                             horizontal: 20.w, vertical: 12.h),
//                         filled: true,
//                         fillColor: Colors.white,
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(30.r),
//                           borderSide: BorderSide.none,
//                         ),
//                         suffixIcon: IconButton(
//                           icon:
//                               Icon(Icons.attach_file, color: Colors.grey[600]),
//                           onPressed: () {
//                             // Add attachment functionality here
//                           },
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 8.w),
//                   GestureDetector(
//                     onTap: () {
//                       final receiverId = widget.receiverId;
//                       final text = messageController.text.trim();
//                       if (text.isNotEmpty && receiverId.isNotEmpty) {
//                         chatController.sendPrivateMessage(
//                             widget.receiverId, text);
//                         messageController.clear();
//                         _scrollToBottom();
//                       }
//                     },
//                     child: Container(
//                       padding: EdgeInsets.all(12.w),
//                       decoration: const BoxDecoration(
//                         shape: BoxShape.circle,
//                         gradient: LinearGradient(
//                           colors: [Color(0xff007CFC), Color(0xff00C4B4)],
//                         ),
//                       ),
//                       child: Icon(Icons.send, color: Colors.white, size: 24.r),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
