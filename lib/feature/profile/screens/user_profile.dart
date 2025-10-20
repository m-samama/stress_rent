import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stress_rant/core/components/custom_button.dart';

import 'package:stress_rant/feature/follower/controller/follower_controller.dart';
import 'package:stress_rant/feature/profile/model/user_modal.dart';

import '../../../core/components/custom_outline_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/utils/app_colors.dart';

import '../controller/fetch_profile_controller.dart';

class UserProfileScreen extends StatefulWidget {
  final String userId;

  const UserProfileScreen({super.key, required this.userId});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  late final UserProfileController2 profileController;
  late final FollowController followController;

  @override
  void initState() {
    super.initState();

    if (Get.isRegistered<UserProfileController2>()) {
      profileController = Get.find<UserProfileController2>();
    } else {
      profileController = Get.put(UserProfileController2());
    }

    if (Get.isRegistered<FollowController>()) {
      followController = Get.find<FollowController>();
    } else {
      followController = Get.put(FollowController());
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      profileController.fetchProfileDetails(widget.userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Color(0xffF0F9FF),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset(
          "assets/image/stress_rant_home.png",
          width: 136.w,
          height: 40.h,
          fit: BoxFit.contain,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: () async {
          await profileController.fetchProfileDetails(widget.userId);
        },
        child: Obx(() {
          if (profileController.isProfileDetailsAvailable.value) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          final profile = profileController.profileResponse.value;

          if (profile == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("No profile data found"),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      profileController.fetchProfileDetails(widget.userId);
                    },
                    child: Text("Retry"),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Stack(
              children: [
                Column(
                  children: [
                    // Background Image
                    Image.asset(
                      "assets/image/profile_background.png",
                      height: 200.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    SizedBox(height: 8.h),

                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                statItem("${profile.stats?.followers ?? 0}",
                                    "Followers"),
                                SizedBox(width: 20.w),
                                statItem("${profile.stats?.following ?? 0}",
                                    "Following"),
                                SizedBox(width: 16.w),
                                CustomOutlineButton(
                                  text: "Send Gift",
                                  width: 96.26.w,
                                  height: 34.45.h,
                                  textFontSize: 15.sp,
                                  borderRadius: 6.r,
                                  textFontWeight: FontWeight.w400,
                                  color: const Color(0xff29605E),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Obx(() {
                              final isLoading =
                                  followController.isLoading.value;
                              final isFollowing =
                                  followController.isFollowing(widget.userId);

                              return Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomText(
                                                text: profile.username ??
                                                    "No username",
                                                fontSize: 20.sp,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                              ),
                                              SizedBox(height: 4.h),
                                              CustomText(
                                                text: profile.email ?? "",
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.grey,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  isLoading
                                      ? const SizedBox(
                                          width: 25,
                                          height: 25,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2),
                                        )
                                      : CustomButton2(
                                          onTap: () async {
                                            if (isFollowing) {
                                              await followController
                                                  .unfollowUser(widget.userId);
                                            } else {
                                              await followController
                                                  .followUser(widget.userId);
                                            }
                                            await profileController
                                                .fetchProfileDetails(
                                                    widget.userId);
                                          },
                                          text: isFollowing
                                              ? "Following"
                                              : "Follow",
                                          width: 85.w,
                                          height: 35.h,
                                          textFontSize: 13,
                                          borderRadius: 6.r,
                                          backgroundColor: isFollowing
                                              ? Colors.grey.withOpacity(0.4)
                                              : AppColors.primaryColor,
                                        ),
                                  SizedBox(width: 10.w),
                                  CustomOutlineButton(
                                    text: "Message",
                                    width: 90.w,
                                    height: 35.h,
                                    textFontSize: 13,
                                    borderRadius: 6.r,
                                    textFontWeight: FontWeight.w400,
                                    color: const Color(0xff29605E),
                                  ),
                                ],
                              );
                            })
                          ],
                        ),
                      ),
                    ),

                    // User Info and Action Buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(width: 16.w),
                          // Wrap(
                          //   spacing: 4.w,
                          //   runSpacing: 8.h,
                          //   children: [
                          //     Obx(() {
                          //       final isFollowing = profile.isFollowing;

                          //       if (isFollowing) {
                          //         return CustomButton(
                          //           onTap: () {
                          //             // Unfollow logic
                          //             followController.unfollowUser(widget.userId);
                          //             profileController.refreshProfile();
                          //           },
                          //           text: "Following",
                          //           width: 95.w,
                          //           height: 35.h,
                          //           textFontSize: 13,
                          //           textFontWeight: FontWeight.w500,
                          //           borderRadius: 6.r,
                          //         );
                          //       }

                          //       return CustomButton(
                          //         onTap: () async {
                          //           await followController.followUser(widget.userId);
                          //           profileController.refreshProfile();
                          //         },
                          //         text: "Follow",
                          //         width: 85.w,
                          //         height: 35.h,
                          //         textFontSize: 13,
                          //         textFontWeight: FontWeight.w400,
                          //         borderRadius: 6.r,
                          //       );
                          //     }),
                          //     CustomOutlineButton(
                          //       onTap: () {
                          //         // Message logic
                          //       },
                          //       text: "Message",
                          //       width: 90.w,
                          //       height: 35.h,
                          //       textFontSize: 13,
                          //       borderRadius: 6.r,
                          //       textFontWeight: FontWeight.w400,
                          //       color: const Color(0xff29605E),
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Bio Section
                    _buildSectionTitle("Bio", width),

                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 1,
                            spreadRadius: 1,
                            offset: Offset(2, 2),
                          )
                        ],
                      ),
                      child: CustomText(
                        text: profile.bio?.isNotEmpty == true
                            ? profile.bio!
                            : "No bio available",
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff000000).withOpacity(0.60),
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // Latest Posts Section
                    _buildSectionTitle("Latest Posts", width),

                    _buildPostsList(profile.posts),

                    SizedBox(height: 30.h),
                  ],
                ),

                // Profile Picture
                Positioned(
                  left: 16.w,
                  top: 140.h,
                  child: Container(
                    height: 105.h,
                    width: 105.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xffEEf0f8),
                      border: Border.all(color: Colors.white, width: 3.w),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        profile.avatar?.isNotEmpty == true
                            ? profile.avatar!
                            : "https://via.placeholder.com/150",
                        width: 108.w,
                        height: 108.h,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.person,
                              size: 50.w, color: Colors.grey);
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return CircularProgressIndicator();
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPostsList(List<dynamic> posts) {
    if (posts.isEmpty) {
      return Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1,
              spreadRadius: 1,
              offset: Offset(2, 2),
            )
          ],
        ),
        child: Center(
          child: CustomText(
            text: "No posts yet",
            fontSize: 15.sp,
            fontWeight: FontWeight.w400,
            color: Colors.grey,
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        // ✅ Type casting safely
        if (post is UserPost2) {
          return _buildPostItem(post);
        } else {
          // Agar type match nahi karta toh skip karo
          return SizedBox();
        }
      },
    );
  }

  Widget _buildSectionTitle(String title, double width) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomText(
            text: title,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildPostItem(UserPost2 post) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 2,
            spreadRadius: 1,
            offset: Offset(1, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== Top Row (Username + Share Icon) =====
          Row(
            children: [
              // Username
              Expanded(
              child: Text(
                post.stressorName,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff29605E),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
              // Share Icon
              Icon(
                Icons.share_outlined,
                color: const Color(0xff29605E),
                size: 16.w,
              ),
            ],
          ),

          SizedBox(height: 4.h),

          // ===== Post Text =====

          Center(
            child: Text(
              post.title,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Center(
            child: Text(
              post.content,
              style: TextStyle(
                fontSize: 13.sp,
                color: Colors.black.withOpacity(0.75),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          SizedBox(height: 8.h),

          // ===== Bottom Row (Comments + Time + Menu) =====
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Comment count (left side)
              Row(
                children: [
                  Image.asset(
                    'assets/image/Vector2.png',
                    width: 18,
                    height: 18,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    "${post.commentsCount}",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.black.withOpacity(0.6),
                    ),
                  ),
                ],
              ),

              // Right side (time + 3 dots)
              Row(
                children: [
                  Text(
                    post.createdAtFormatted,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Icon(
                    Icons.more_horiz,
                    size: 16.w,
                    color: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
  

  Color _parseColor(String colorString) {
    try {
      return Color(int.parse(colorString.replaceAll('#', '0xFF')));
    } catch (e) {
      return Colors.blue; // Default color
    }
  }

  Widget statItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.w700,
            fontSize: 19.sp,
            color: Color(0xff29605E),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.dmSans(
            color: Colors.black.withOpacity(0.6),
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
