import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/bottom_nav/controller/bottom_nav_controller.dart';
import 'package:stress_rant/feature/follower/controller/follower_controller.dart';
import 'package:stress_rant/feature/home/controller/fetch_post_controller.dart';
import 'package:stress_rant/feature/home/screens/post_cart_detail.dart';
import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';
import 'package:stress_rant/feature/profile/controller/update_stress_controller.dart';
import 'package:stress_rant/feature/profile/screens/edit_profile.dart';

import '../../../core/components/custom_text.dart';
import '../../../core/utils/app_colors.dart';
import '../../auth/controller/gender_dropdown_controller.dart';
import '../../auth/controller/stressor_icon_controller.dart';
import '../controller/change_profile_controller.dart';
import '../controller/fetch_profile_controller.dart';
import '../controller/profile_bar_controller.dart';
import '../controller/profile_controller.dart';
import '../controller/progress_controller.dart';

class MyActivityScreen extends StatelessWidget {
  final progressController = Get.find<ProgressController>();
  final navController = Get.find<BottomNavController>();

  //* Added binding
  final controller = Get.find<ChangeProfileController>();
  final profileController = Get.find<ProfileController>();
  final iconController = Get.find<IconStyleDropdownController>();
  final barController = Get.put(BarController());
  final fetchProfile = Get.put(FetchProfileController());
  final fetchIcons = Get.put(StressorIconController());
  final updateProfileIconStyle = Get.put(UpdateStressController());
  final fetchPosts = Get.put(FetchPostController());

  final followController = Get.put(FollowController());
  final profileUserId = "user_id_here";
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    debugPrint(
        "++++++++++++++++++++++++++++++Width++++++++++++++++++++++++++++++++++$width");
    // ignore: unused_local_variable
    final double spacing = 19.2;

    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    return Scaffold(
      backgroundColor: Color(0xffF0F9FF),
      body: RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: () async {
          await fetchProfile.fetchProfileDetails();
          barController.selectedIcon();
          fetchIcons.fetchStressorIcons();
        },
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Column(
                children: [
                  //* App bar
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
                            bottom: 20.0,
                            left: 16,
                            right: 16,
                          ),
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
                                  //* changeHomeController.updateIndex(1);
                                },
                                child: Row(
                                  children: [
                                    // Image.asset(
                                    //   "assets/icons/edit.png",
                                    //   height: 25.h,
                                    //   width: 25.w,
                                    // ),
                                    SizedBox(
                                      width: 8.w,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        controller.updateIndex(2);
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

                  //* Background Image
                  //  Back Button

                  Stack(
                    children: [
                      Obx(
                        () {
                          final profile = fetchProfile.profileResponse.value;

                          if (fetchProfile.isProfileDetailsAvailable.value) {
                            return Shimmer.fromColors(
                              baseColor: const Color(0xFFD6F0FA),
                              highlightColor: const Color(0xFFF0F9FF),
                              child: Container(
                                height: 200.h,
                                width: 440.w,
                                color: Colors.white,
                              ),
                            );
                          }

                          if (profile == null) {
                            return Image.asset(
                              "assets/image/profile_background.png",
                              height: 200.h,
                              width: 440.w,
                              fit: BoxFit.cover,
                            );
                          }

                          // Show fetched cover image or default
                          final coverToShow = profile.cover ??
                              "assets/image/profile_background.png";

                          return coverToShow.startsWith("http")
                              ? Image.network(
                                  coverToShow,
                                  height: 200.h,
                                  width: 440.w,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Image.asset(
                                    "assets/image/profile_background.png",
                                    height: 200.h,
                                    width: 440.w,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : Image.asset(
                                  coverToShow,
                                  height: 200.h,
                                  width: 440.w,
                                  fit: BoxFit.cover,
                                );
                        },
                      ),
                      Positioned(
                        top: 40.h,
                        left: 16.w,
                        child: GestureDetector(
                          onTap: () {
                            final profileController =
                                Get.find<ChangeProfileController>();
                            profileController.updateIndex(0);
                          },
                          child: Image.asset(
                            'assets/image/arrownon.png',
                            width: 18,
                            height: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Image.asset(
                  //   "assets/image/profile_background.png",
                  //   height: 200.h,
                  //   width: 440.w,
                  //   fit: BoxFit.cover,
                  // ),

                  SizedBox(
                    height: 12.h,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Obx(() {
                          final profile = fetchProfile.profileResponse.value;

                          if (fetchProfile.isProfileDetailsAvailable.value) {
                            return CircularProgressIndicator();
                          }

                          if (profile == null) {
                            return Text("No profile found");
                          }

                          return Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  controller.updateIndex(1);
                                  profileController.updateTabIndex(0);
                                },
                                child: statItem(
                                    "${profile.stats?.followers ?? 0}",
                                    "Followers"),
                              ),

                              GestureDetector(
                                onTap: () {
                                  controller.updateIndex(1);
                                  profileController.updateTabIndex(1);
                                },
                                child: statItem(
                                    "${profile.stats?.following ?? 0}",
                                    "Following"),
                              ),

                              // Text("Followers: ${profile.stats?.followers ?? 0}"),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Obx(() {
                                final profile =
                                    fetchProfile.profileResponse.value;

                                if (fetchProfile
                                    .isProfileDetailsAvailable.value) {
                                  return Shimmer.fromColors(
                                    baseColor: const Color(0xFFD6F0FA),
                                    highlightColor: const Color(0xFFF0F9FF),
                                    child: Container(
                                      width: double.infinity,
                                      height: 22.h,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                      ),
                                    ),
                                  );
                                }

                                if (profile == null ||
                                    profile.username == null ||
                                    profile.username!.isEmpty) {
                                  return Text(
                                    "No profile found",
                                    style: TextStyle(
                                        color: Colors.red, fontSize: 16),
                                  );
                                }

                                return Align(
                                  alignment: AlignmentDirectional.topStart,
                                  child: CustomText(
                                    text: profile.username ?? "No username",
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              })
                            ],
                          ),
                        ),
                        SizedBox(width: 16.w),
                        // Obx(() {
                        //   final isFollowing =
                        //       followController.isFollowing(profileUserId);

                        //   if (isFollowing) {
                        //     return CustomButton(
                        //       onTap: () {}, // disable
                        //       text: "Following",
                        //       width: 95.w,
                        //       height: 35.h,
                        //       textFontSize: 13,
                        //       textFontWeight: FontWeight.w500,
                        //       borderRadius: 6.r,
                        //     );
                        //   }

                        //   return followController.isLoading.value
                        //       ? CircularProgressIndicator(
                        //           color: AppColors.primaryColor)
                        //       : CustomButton(
                        //           onTap: () async {
                        //             await followController
                        //                 .followUser(profileUserId);
                        //           },
                        //           text: "Follow",
                        //           width: 85.w,
                        //           height: 35.h,
                        //           textFontSize: 13,
                        //           textFontWeight: FontWeight.w400,
                        //           borderRadius: 6.r,
                        //         );
                        // }),
                        // Column(
                        //   children: [
                        //     Row(
                        //       children: [
                        //         CustomButton(
                        //           onTap: () async {
                        //             await followController
                        //                 .followUser(profileUserId);
                        //           },
                        //           text: "Follow",
                        //           width: 85.w,
                        //           height: 35.h,
                        //           textFontSize: 13,
                        //           textFontWeight: FontWeight.w400,
                        //           borderRadius: 6.r,
                        //         ),
                        //         gapW8,
                        //         CustomOutlineButton(
                        //           text: "Message",
                        //           width: 90.w,
                        //           height: 35.h,
                        //           textFontSize: 13,
                        //           borderRadius: 6.r,
                        //           textFontWeight: FontWeight.w400,
                        //           color: const Color(0xff29605E),
                        //         ),
                        //       ],
                        //     ),
                        //   ],
                        // ),
                      ],
                    ),
                  ),

                  gapH32,

                  // CustomTitleText(
                  //   title: "Recent Activity",
                  //   fontSize: 20.sp,
                  //   fontWeight: FontWeight.w600,
                  //   color: AppColors.primaryColor,
                  //   padding:
                  //       EdgeInsets.only(bottom: 0, top: 8.0, left: width / 2.1),
                  // ),

                  Column(
                    children: [
                      CustomText(
                        text: "Recent Activity",
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                      Obx(() {
                        if (fetchPosts.isLoading.value) {
                          return const PostShimmerLoader();
                        }

                        final currentUserId =
                            fetchProfile.profileResponse.value?.id;
                        final userPosts = fetchPosts.posts
                            .where((post) => post.userId == currentUserId)
                            .toList();

                        if (userPosts.isEmpty) {
                          return const Center(child: Text("No posts by you"));
                        }

                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: userPosts.length,
                          itemBuilder: (context, index) {
                            final post = userPosts[index];
                            return FeedTile(
                              postId: post.id ?? "",
                              userId: post.userId ?? "",
                              item: FeedItem(
                                userId: post.userId ?? "",
                                username: post.username ?? "Unknown",
                                title: post.stressorName ?? post.title ?? "",
                                snippet: post.content ?? "",
                                comments: post.commentsCount,
                                postedAt:
                                    DateTime.tryParse(post.createdAt ?? "") ??
                                        DateTime.now(),
                                avatarPng:
                                    post.userStressLevel?.emoji?.isNotEmpty ==
                                            true
                                        ? post.userStressLevel!.emoji!
                                        : "assets/image/default.png",
                              ),
                            );
                          },
                        );
                      }),
                    ],
                  ),
                  gapH64,
                  gapH64,
                ],
              ),

              //* Profile Picture
              Positioned(
                left: 10,
                top: responsiveHelper.responseTop(),
                child: Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => EditProfile()),
                        );
                      },
                      child: Obx(() {
                        final profile = fetchProfile.profileResponse.value;

                        if (fetchProfile.isProfileDetailsAvailable.value) {
                          return const SizedBox(
                            height: 105,
                            width: 105,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }

                        if (profile == null) {
                          return const SizedBox(
                            height: 105,
                            width: 105,
                            child: Center(
                              child: Text(
                                "No profile found",
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 14),
                              ),
                            ),
                          );
                        }

                        // ✅ Check if avatar URL is empty or invalid
                        final avatarUrl = profile.avatar;
                        final hasValidAvatar =
                            avatarUrl != null && avatarUrl.isNotEmpty;

                        return Container(
                          height: 105.h,
                          width: 105.w,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xffEEf0f8),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: ClipOval(
                              child: hasValidAvatar
                                  ? Image.network(
                                      avatarUrl,
                                      width: 108.w,
                                      height: 108.h,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return const Center(
                                          child: Text(
                                            "No Profile",
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12),
                                          ),
                                        );
                                      },
                                    )
                                  : const Center(
                                      child: Text(
                                        "No Profile",
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                    ),
                            ),
                          ),
                        );
                      }),
                    ),

                    Positioned(
                      bottom: 7,
                      right: 7,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => EditProfile()),
                          );
                        },
                        child: Image.asset(
                          "assets/image/profileedit.png",
                          width: 25.w,
                          height: 25.h,
                        ),
                      ),
                      //  Obx(
                      //   () => Image.network(
                      //     barController.selectedStickerPath.value,
                      //     width: 33.w,
                      //     height: 33.h,
                      //   ),
                      // ),
                    ),

                    // Positioned(
                    //   bottom: 7,
                    //   right: 7,
                    //   child: GestureDetector(
                    //     onTap: () {
                    //       Navigator.push(
                    //         context,
                    //         MaterialPageRoute(
                    //             builder: (context) => EditProfile()),
                    //       );
                    //     },
                    //     child: Obx(
                    //       () => Image.network(
                    //         barController.selectedStickerPath.value,
                    //         width: 33.w,
                    //         height: 33.h,
                    //         errorBuilder: (context, error, stackTrace) =>
                    //             const SizedBox(),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget statItem(String value, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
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
                color: Colors.black.withValues(alpha: 0.6),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}

/// ---------- FEED TILE ----------
class FeedTile extends StatefulWidget {
  final FeedItem item;
  final String postId;
  final String userId;

  const FeedTile(
      {super.key,
      required this.postId,
      required this.userId,
      required this.item});

  @override
  State<FeedTile> createState() => _FeedTileState();
}

class _FeedTileState extends State<FeedTile> {
  String timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inDays > 0) return "${diff.inDays}d";
    if (diff.inHours > 0) return "${diff.inHours}h";
    if (diff.inMinutes > 0) return "${diff.inMinutes}m";
    return "";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PostCartDetail(postId: widget.postId),
            ),
          );
        },
        child: Card(
          color: Colors.white,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: Color(0xffE0F0F5)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        // if (widget.item.userId.isNotEmpty) {
                        //   Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //       builder: (context) =>
                        //           UserProfileScreen(userId: widget.item.userId),
                        //     ),
                        //   );
                        // }
                      },
                      child: widget.item.avatarPng.startsWith('http')
                          ? Image.network(
                              widget.item.avatarPng,
                              width: 25,
                              height: 25,
                              fit: BoxFit.fill,
                              errorBuilder: (_, __, ___) => Image.asset(
                                "assets/image/default.png",
                                width: 25,
                                height: 25,
                              ),
                            )
                          : Image.asset(
                              widget.item.avatarPng,
                              width: 25,
                              height: 25,
                              fit: BoxFit.fill,
                            ),
                    ),

                    // Image.asset(
                    //   widget.item.avatarPng,
                    //   width: 28,
                    //   height: 28,
                    // ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.item.username,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColordark,
                        ),
                      ),
                    ),
                    Text(
                      widget.item.title,
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black),
                    ),
                    const Spacer(),
                    Image.asset(
                      'assets/image/Vector.png',
                      width: 18,
                      height: 18,
                    ),
                  ],
                ),
                //
                Padding(
                  padding: const EdgeInsets.only(left: 36, right: 8, top: 2),
                  child: Text(
                    widget.item.snippet,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                ),
                //
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(left: 12, right: 8),
                  child: Row(
                    children: [
                      Text("${widget.item.comments}",
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black)),
                      gapW4,
                      Image.asset(
                        'assets/image/Vector2.png',
                        width: 18,
                        height: 18,
                      ),
                      const Spacer(),
                      Image.asset(
                        'assets/image/Vector (1).png',
                        width: 12,
                        height: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(timeAgo(widget.item.postedAt),
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------- MOCK DATA ----------
class FeedItem {
  final String userId;
  final String username;
  final String title;
  final String snippet;
  final int comments;
  final DateTime postedAt;
  final String avatarPng; // ✅ ab PNG ka path hoga

  FeedItem({
    required this.userId,
    required this.username,
    required this.title,
    required this.snippet,
    required this.comments,
    required this.postedAt,
    required this.avatarPng,
  });
}
