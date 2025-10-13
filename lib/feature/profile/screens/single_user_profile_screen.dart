import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:stress_rant/core/components/custom_button.dart';
import 'package:stress_rant/core/components/custom_outline_button.dart';
import 'package:stress_rant/core/components/custom_text.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/feature/auth/controller/sign_in_controller.dart';
import 'package:stress_rant/feature/chat/screens/chat_detail_screen.dart';
import 'package:stress_rant/feature/follower/controller/follower_controller.dart';
import 'package:stress_rant/feature/profile/controller/get_single_user_controller.dart';

class FetchSingleUserProfile extends StatelessWidget {
  final String userId;

  FetchSingleUserProfile({super.key, required this.userId});

  final FetchSingleUserProfileController controller =
  Get.put(FetchSingleUserProfileController());
  final FollowController followController = Get.put(FollowController());
  final signInController= Get.put(SignInController);



  @override
  Widget build(BuildContext context) {
    // Fetch profile details once on widget build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // controller.fetchSingleProfileDetails(userId);
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Header
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 40.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          "assets/image/stress_rant_home.png",
                          width: 120.w,
                          height: 60.h,
                          fit: BoxFit.cover,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/icons/edit.png",
                              height: 25.h,
                              width: 25.w,
                            ),
                            SizedBox(width: 12.w),
                            Image.asset(
                              "assets/icons/setting.png",
                              height: 25.h,
                              width: 25.w,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Profile Background Image
                  // Profile Background Image with Avatar
                  // Profile Background Image with Avatar + Follower/Following
                  SizedBox(
                    height: 220.h,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: Image.asset(
                            "assets/image/profile_background.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          bottom: -170.h,
                          left: 16.w,
                          right: 100.w,
                          child: Obx(() {
                            final profile = controller.profileResponse.value;
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // Profile Avatar
                                CircleAvatar(
                                  radius: 60.r,
                                  backgroundImage: profile?.avatar != null
                                      ? NetworkImage(profile!.avatar!)
                                      : const AssetImage("assets/images/default_avatar.png") as ImageProvider,
                                  onBackgroundImageError: (exception, stackTrace) {
                                    print('Avatar load error: $exception');
                                  },
                                  child: profile?.avatar == null
                                      ? const Icon(Icons.person, size: 50, color: Colors.grey)
                                      : null,
                                ),

                                // Followers & Following
                                Row(
                                  children: [
                                    Column(
                                      children: [
                                        CustomText(
                                          text:  "0",
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                        SizedBox(height: 4.h),
                                        CustomText(
                                          text: "Followers",
                                          fontSize: 18.sp,
                                          color: Colors.grey, fontWeight: FontWeight.bold,
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 16.w),
                                    Column(
                                      children: [
                                        CustomText(
                                          text:  "0",
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                        SizedBox(height: 4.h),
                                        CustomText(
                                          text: "Following",
                                          fontSize: 18.sp,
                                          color: Colors.grey, fontWeight: FontWeight.bold,
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              ],
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 90.h), // Add spacing for avatar overlap


                  SizedBox(height: 16.h),
                ],
              ),
            ),

            SizedBox(height: 80.h),

            // User Info Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Obx(() {
                if (controller.isProfileDetailsAvailable.value) {
                  return Shimmer.fromColors(
                    baseColor: const Color(0xFFD6F0FA),
                    highlightColor: const Color(0xFFF0F9FF),
                    child: Container(
                      width: double.infinity,
                      height: 100.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  );
                }

                final profile = controller.profileResponse.value;
                if (profile == null) {
                  return Center(
                    child: CustomText(
                      text: "No profile data available",
                      fontSize: 16.sp,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }

                return Row(
                  children: [
                    // Username
                    CustomText(
                      text: profile.username.length > 20
                          ? '${profile.username.substring(0, 5)}...'
                          : profile.username,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(width: 20.h),

                    // Follow Button
                    Obx(() {
                      final isFollowing = followController.isFollowing(userId);
                      return CustomButton(
                        onTap: followController.isLoading.value
                            ? null // Disable button during loading
                            : () {
                          print('Button tapped: isFollowing=$isFollowing, userId=$userId');
                          if (isFollowing) {
                            followController.unfollowUser(userId);
                          } else {
                            followController.followUser(userId);
                          }
                        },
                        text: followController.isLoading.value
                            ? "Loading..."
                            : isFollowing
                            ? "Unfollow"
                            : "Follow",
                        width: 120.w,
                        height: 38.h,
                        textFontSize: 15.sp,
                        textFontWeight: FontWeight.w400,
                        borderRadius: 6.r,
                      );
                    }),
                    SizedBox(width: 12.h),

                    // Actions
                    CustomOutlineButton(
                      onTap: (){
                        // Get.to(ChatDetailScreen(receiverId:userId));
                      },
                      text: "Share Profile",
                      width: 120.w,
                      height: 40.h,
                      textFontSize: 15.sp,
                      borderRadius: 8.r,
                      textFontWeight: FontWeight.w400,
                      color: const Color(0xff29605E),
                    ),
                  ],
                );
              }),
            ),

            // Recent Activities Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Activity',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  activityCard('Feeling at my wits end with everyone and everything', '1m'),
                  activityCard('Just feeling blah today', '2m'),
                  activityCard('Thought today was going to be a good day and then lost my phone at the coffee shop', '5m'),
                ],
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget activityCard(String text, String time) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.blue,
              child: const Icon(Icons.person, size: 16, color: Colors.white),
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(text)),
            const SizedBox(width: 8),
            Text(time, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}