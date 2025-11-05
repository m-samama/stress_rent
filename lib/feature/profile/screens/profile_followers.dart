import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/feature/chat/controller/change_chat_controller.dart';
import 'package:stress_rant/feature/follower/controller/profile_follow_controller.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/profile/controller/fetch_profile_controller.dart';
import '../../../../core/components/custom_text.dart';
import '../../../../core/utils/app_colors.dart';
import '../controller/change_profile_controller.dart';
import '../controller/profile_controller.dart';

class ProfileFollowers extends StatelessWidget {
  ProfileFollowers({super.key});
  final changeHomeController = Get.find<ChangeChatController>();
  final fetchProfile = Get.put(FetchProfileController());

  final TextEditingController userSearchController = TextEditingController();
  final controller = Get.find<ChangeProfileController>();
  final profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

    double width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Color(0xffEEf0f8),
      body: Column(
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
                  padding:
                      const EdgeInsets.only(bottom: 20.0, left: 16, right: 16),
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
                            SizedBox(
                              width: 8.w,
                            ),
                            GestureDetector(
                              onTap: () {
                                controller.updateIndex(2);
                                // Navigator.push(
                                //     context,
                                //     MaterialPageRoute(
                                //         builder: (context) => SettingScreen()));
                              },
                              child: Image.asset(
                                "assets/icons/setting.png",
                                height: 25.h,
                                width: 25.w,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 16.h,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    controller.updateIndex(0);
                  },
                  child: Icon(Icons.arrow_back_ios_sharp),
                ),
                SizedBox(
                  width: width / 3.8,
                ),
                // Row(
                //   children: [
                //     Align(
                //       alignment: Alignment.center,
                //       child: CustomText(
                //         text: "hlthwarrior4",
                //         fontSize: 22.sp,
                //         fontWeight: FontWeight.w600,
                //         color: Color(0xff000000),
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
          Obx(() {
            final profile = fetchProfile.profileResponse.value;

            if (fetchProfile.isProfileDetailsAvailable.value) {
              return CircularProgressIndicator();
            }

            if (profile == null) {
              return Text("No profile found");
            }

            return //* Add here Tab Bar
                Container(
              padding: EdgeInsets.only(top: 16),
              child: TabBar(
                labelPadding: EdgeInsets.zero,
                indicatorColor: AppColors.primaryColor,
                dividerColor: Colors.transparent,
                controller: profileController.tabController,
                tabs: [
                  Tab(
                    child: tabTitle(
                        "${profile.stats?.followers ?? 0}", "Followers"),
                  ),
                  Tab(
                    child: tabTitle(
                        "${profile.stats?.following ?? 0}", "Following"),
                  ),
                ],
              ),
            );
          }),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xffEEf0f8),
              ),
              width: double.infinity,
              child: TabBarView(
                controller: profileController.tabController,
                children: [
                  Follow(isFollowers: true),
                  Follow(isFollowers: false),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget tabTitle(final String totalCount, final String titleName) {
    return Tab(
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: totalCount,
              style: GoogleFonts.dmSans(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor),
            ),
            TextSpan(
              text: " $titleName",
              style: GoogleFonts.dmSans(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: Color(0xff000000).withValues(alpha: 0.60),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class Follow extends StatelessWidget {
  final bool isFollowers; // true = Followers, false = Following
  Follow({super.key, required this.isFollowers});

  final controller = Get.put(FollowerController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final response = isFollowers
          ? controller.followerResponse.value
          : controller.followingResponse.value;

      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }

      if (response == null || response.data == null || response.data!.isEmpty) {
        return Center(
            child: Text("No ${isFollowers ? "followers" : "following"} found"));
      }

      return ListView.builder(
        itemCount: response.data!.length,
        itemBuilder: (context, index) {
          final user = response.data![index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0, left: 12),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: user.avatar != null
                    ? NetworkImage(user.avatar!)
                    : AssetImage("assets/image/following_profile_2.png")
                        as ImageProvider,
              ),
              title: Text(
                user.username ?? "Unknown",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              subtitle: Text(user.bio ?? ""),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/image/Group 178.png",
                    height: 40.h,
                    width: 40.w,
                  ),
                  // Icon(Icons.message, color: Colors.blue),
                  SizedBox(width: 8),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      controller.handleMenuAction(value, user.id ?? "");
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                          value: "Invite", child: Text("Invite")),
                      const PopupMenuItem(value: "Nudge", child: Text("Nudge")),
                      const PopupMenuItem(
                          value: "Unfollow",
                          child: Text("Unfollow",
                              style: TextStyle(color: Colors.red))),
                      const PopupMenuItem(
                          value: "Block",
                          child: Text("Block",
                              style: TextStyle(color: Colors.red))),
                    ],
                    child: const Icon(Icons.more_vert),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}

// class Follow extends StatelessWidget {
//   const Follow({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final TextEditingController userSearchController = TextEditingController();
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(
//               left: 16.0, right: 16.0, top: 16, bottom: 16.0),
//           child: CustomTextFormFieldWithoutIcon(
//             controller: userSearchController,
//             fillColorIsTrue: true,
//             fillColor: Colors.white,
//             suffixIcon: Icon(
//               Icons.search,
//               color: AppColors.primaryColor,
//             ),
//             hintText: "Search",
//             borderRadius: BorderRadius.circular(6.r),
//             cursorColor: Colors.white.withValues(alpha: 0.60),
//           ),
//         ),
//         Expanded(
//           child: Padding(
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//             child: ListView.builder(
//               itemCount: 8,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 8.0),
//                   child: ListTile(
//                     contentPadding: EdgeInsets.zero,
//                     leading: Image.asset(
//                       "assets/image/following_profile_2.png",
//                       height: 50.h,
//                       width: 50.w,
//                     ),
//                     title: CustomText(
//                       text: "gloria${index + 1}",
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w400,
//                       color: Color(0xff000000),
//                     ),
//                     trailing: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Image.asset(
//                           "assets/icons/profile_message.png",
//                           height: 40.h,
//                           width: 40.w,
//                         ),
//                         SizedBox(width: 8.h),
//                         PopupMenuButton<String>(
//                           color: Colors.white,
//                           offset: const Offset(-20, 0),
//                           onSelected: (value) {
//                             if (value == "Invite") {
//                               print("Invite Clicked");
//                             } else if (value == "Nudge") {
//                               print("Nudge Clicked");
//                             } else if (value == "Unfollow") {
//                               print("Unfollow Clicked");
//                             } else if (value == "Block") {
//                               print("Block Clicked");
//                             }
//                           },
//                           itemBuilder: (context) => [
//                             const PopupMenuItem(
//                               padding: EdgeInsets.only(left: 16),
//                               value: "Invite",
//                               child: Text("Invite"),
//                             ),
//                             const PopupMenuItem(
//                               padding: EdgeInsets.only(left: 16),
//                               value: "Nudge",
//                               child: Text("Nudge"),
//                             ),
//                             const PopupMenuItem(
//                               padding: EdgeInsets.only(left: 16),
//                               value: "Unfollow",
//                               child: Text(
//                                 "Unfollow",
//                                 style: TextStyle(color: Colors.red),
//                               ),
//                             ),
//                             const PopupMenuItem(
//                               padding: EdgeInsets.only(left: 16),
//                               value: "Block",
//                               child: Text(
//                                 "Block",
//                                 style: TextStyle(color: Colors.red),
//                               ),
//                             ),
//                           ],
//                           child: const Icon(Icons.more_vert),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
