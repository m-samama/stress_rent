import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/follower/controller/follower_controller.dart';
import 'package:stress_rant/feature/home/controller/fetch_post_controller.dart';
import 'package:stress_rant/feature/home/screens/post_cart_detail.dart';
import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';
import 'package:stress_rant/feature/profile/controller/update_stress_controller.dart';
import 'package:stress_rant/feature/profile/screens/profile_stresser.dart';

import '../../../core/components/custom_outline_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/components/custom_title_text.dart';
import '../../../core/utils/app_colors.dart';
import '../../auth/controller/gender_dropdown_controller.dart';
import '../../auth/controller/stressor_icon_controller.dart';
import '../controller/change_profile_controller.dart';
import '../controller/fetch_profile_controller.dart';
import '../controller/profile_bar_controller.dart';
import '../controller/profile_controller.dart';
import '../controller/progress_controller.dart';

class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _resolveEmojiPath(String? emoji) {
    if (emoji == null || emoji.isEmpty) {
      return "assets/image/default.png";
    }

    if (emoji.startsWith("http")) {
      return emoji; // network emoji
    }

    // local asset emoji
    return emoji.contains("assets/") ? emoji : "assets/image/${emoji}";
  }

  final progressController = Get.find<ProgressController>();

  //* Added binding
  final controller = Get.find<ChangeProfileController>();
  final profileController = Get.find<ProfileController>();
  final iconController = Get.find<IconStyleDropdownController>();
  final barController = Get.put(BarController());
  final fetchPosts = Get.put(FetchPostController());
//////////////////////////CONTROLLER//////////////////////////////////////////
  final fetchProfile = Get.put(FetchProfileController());

  final fetchIcons = Get.put(StressorIconController());
//////////////////////////EDIT CONTROLLER//////////////////////////////////////////

  final updateProfileIconStyle = Get.put(UpdateStressController());
  // ProfileScreen({super.key}){
  final List<String> fakeStressorNames = [
    "Work",
    "Health",
    "Family",
    "Finance",
    "Relationships",
    "Sleep",
    "Study",
    "Commute",
    "Loneliness",
    "Anxiety",
    "Diet",
    "Exercise",
    "Social Media",
    "Kids",
    "Career",
    "Time Management",
    "Household",
    "Pressure",
    "Hormones",
    "Ambition",
    "Grief",
    "Addiction",
    "Performance",
    "Uncertainty",
    "Self-Esteem",
    "Isolation",
    "Overthinking",
    "Financial Goals",
    "Deadlines",
    "Change",
  ];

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
                                    GestureDetector(
                                      onTap: () {
                                        final controller =
                                            Get.find<ChangeProfileController>();
                                        controller.updateIndex(7);
                                        // Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (context) =>
                                        //             EditProfile()));
                                      },
                                      child: Image.asset(
                                        "assets/icons/edit.png",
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
                  Obx(() {
                    final profile = fetchProfile.profileResponse.value;

                    //  Shimmer while loading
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

                    //  Fallback if no profile
                    if (profile == null) {
                      return Image.asset(
                        "assets/image/profile_background.png",
                        height: 200.h,
                        width: 440.w,
                        fit: BoxFit.cover,
                      );
                    }

                    //  Show fetched cover image or default
                    final coverToShow =
                        profile.cover ?? "assets/image/profile_background.png";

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
                  }),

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

                          // 🩶 Shimmer loader when data is loading
                          if (fetchProfile.isProfileDetailsAvailable.value) {
                            return Row(
                              children: List.generate(2, (index) {
                                return Padding(
                                  padding: EdgeInsets.only(right: 20.w),
                                  child: Shimmer.fromColors(
                                    baseColor: const Color(0xFFD6F0FA),
                                    highlightColor: const Color(0xFFF0F9FF),
                                    direction: ShimmerDirection.ltr,
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 40.w,
                                          height: 18.h,
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade300,
                                            borderRadius:
                                                BorderRadius.circular(6.r),
                                          ),
                                        ),
                                        SizedBox(height: 6.h),
                                        Container(
                                          width: 60.w,
                                          height: 14.h,
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade300,
                                            borderRadius:
                                                BorderRadius.circular(6.r),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            );
                          }

                          //  When no data found
                          if (profile == null) {
                            return const Text("No profile found");
                          }

                          //  When data available
                          return Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  controller.updateIndex(1);
                                  profileController.updateTabIndex(0);
                                },
                                child: statItem(
                                  "${profile.stats?.followers ?? 0}",
                                  "Followers",
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  controller.updateIndex(1);
                                  profileController.updateTabIndex(1);
                                },
                                child: statItem(
                                  "${profile.stats?.following ?? 0}",
                                  "Following",
                                ),
                              ),
                            ],
                          );
                        }),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: CustomOutlineButton(
                            text: "Send Gift",
                            width: 96.26.w,
                            height: 34.45.h,
                            textFontSize: 15.sp,
                            borderRadius: 6.r,
                            textFontWeight: FontWeight.w400,
                            color: Color(0xff29605E),
                          ),
                        ),
                      ],
                    ),
                  ),

                  gapH8,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                      width: 100,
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
                                    "Empty",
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
                        Wrap(
                          spacing: 4.w,
                          runSpacing: 8.h,
                          children: [
                            CustomOutlineButton(
                              onTap: () {
                                final controller =
                                    Get.find<ChangeProfileController>();
                                controller.updateIndex(8);
                                // Get.to(() => MyActivityScreen());
                              },
                              text: "My Activity",
                              width: 120.w,
                              height: 35.h,
                              textFontSize: 13,
                              borderRadius: 6.r,
                              textFontWeight: FontWeight.w400,
                              color: const Color(0xff29605E),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: 8.h,
                  ),

                  CustomTitleText(
                    title: "Bio",
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                    padding: EdgeInsets.only(
                        bottom: 8.0, top: 8.0, left: width / 2.1),
                  ),

                  Obx(() {
                    final profile = fetchProfile.profileResponse.value;

                    // ✅ Show shimmer while loading
                    if (fetchProfile.isProfileDetailsAvailable.value) {
                      return Shimmer.fromColors(
                        baseColor: const Color(0xFFD6F0FA),
                        highlightColor: const Color(0xFFF0F9FF),
                        child: Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          padding: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // shimmer line for bio
                              Container(
                                height: 14.h,
                                width: double.infinity,
                                color: Colors.white,
                              ),
                              SizedBox(height: 8.h),
                              Container(
                                height: 14.h,
                                width: MediaQuery.of(context).size.width * 0.8,
                                color: Colors.white,
                              ),
                              SizedBox(height: 8.h),
                              Container(
                                height: 14.h,
                                width: MediaQuery.of(context).size.width * 0.6,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    // ✅ Empty profile fallback
                    if (profile == null) {
                      return Text("Empty");
                    }

                    // ✅ Actual bio display
                    return Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      padding: EdgeInsets.symmetric(
                          vertical: 10.h, horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 1,
                            spreadRadius: 1,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                      child: CustomTitleText(
                        title: "${profile.bio ?? "Your Bio"}",
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff000000).withOpacity(0.6),
                      ),
                    );
                  }),

                  SizedBox(
                    height: 8.h,
                  ),

                  GestureDetector(
                    onTap: () {
                      fetchIcons.fetchStressorIcons();
                    },
                    child: CustomTitleText(
                      title: "Stress Level",
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                      padding: EdgeInsets.only(
                          bottom: 8.0, top: 8.0, left: width / 2.5),
                    ),
                  ),

                  gapH48,

                  // stressssssssssor

                  StressLevelUI(),

                  SizedBox(
                    height: 8.h,
                  ),
                  Column(
                    children: [
                      CustomTitleText(
                        title: "Latest Post",
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                        padding: EdgeInsets.only(
                          bottom: 8.0,
                          top: 8.0,
                          left: width / 2.5,
                        ),
                      ),
                      Obx(() {
                        //  Agar data load ho raha hai
                        if (fetchProfile.isProfileDetailsAvailable.value ||
                            fetchPosts.isLoading.value) {
                          return const PostShimmerLoader();
                        }

                        final profile = fetchProfile.profileResponse.value;
                        final latestPost = profile?.latestPost;

                        //  Agar null ya empty
                        if (latestPost == null ||
                            (latestPost.title?.isEmpty ?? true) &&
                                (latestPost.content?.isEmpty ?? true)) {
                          return const Center(
                              child: Text("No latest post found"));
                        }

                        //  FeedTile me proper values bhejein
                        return FeedTile(
                          postId: latestPost.id ?? "",
                          userId: profile?.id ?? "",
                          item: FeedItem(
                            userId: profile?.id ?? "",
                            username: profile?.username ?? "Unknown",
                            title: latestPost.stressorName?.isNotEmpty == true
                                ? latestPost.stressorName!
                                : (latestPost.title ?? ""),
                            snippet: latestPost.content ?? "",
                            comments: latestPost.commentsCount ?? 0,
                            postedAt:
                                DateTime.tryParse(latestPost.createdAt ?? "") ??
                                    DateTime.now(),
                            avatarPng: _resolveEmojiPath(
                              latestPost.userStressLevel?.emoji,
                            ),
                          ),
                        );
                      }),
                    ],
                  ),

                  // Obx(() {
                  //   final profile = fetchProfile.profileResponse.value;

                  //   // 🟡 Show shimmer while loading
                  //   if (fetchProfile.isProfileDetailsAvailable.value) {
                  //     return Shimmer.fromColors(
                  //       baseColor: const Color(0xFFD6F0FA),
                  //       highlightColor: const Color(0xFFF0F9FF),
                  //       child: Container(
                  //         width: double.infinity,
                  //         margin: EdgeInsets.symmetric(horizontal: 8),
                  //         padding: EdgeInsets.symmetric(
                  //             vertical: 10.h, horizontal: 12.w),
                  //         decoration: BoxDecoration(
                  //           color: Colors.white,
                  //           borderRadius: BorderRadius.circular(6.r),
                  //           boxShadow: [
                  //             BoxShadow(
                  //               color: Colors.black.withOpacity(0.08),
                  //               blurRadius: 3,
                  //               spreadRadius: 1,
                  //               offset: const Offset(1, 2),
                  //             ),
                  //           ],
                  //         ),
                  //         child: Column(
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           children: [
                  //             Container(
                  //               height: 14.h,
                  //               width: double.infinity,
                  //               color: Colors.white,
                  //             ),
                  //             SizedBox(height: 8.h),
                  //             Container(
                  //               height: 14.h,
                  //               width: MediaQuery.of(context).size.width * 0.9,
                  //               color: Colors.white,
                  //             ),
                  //             SizedBox(height: 8.h),
                  //             Container(
                  //               height: 14.h,
                  //               width: MediaQuery.of(context).size.width * 0.7,
                  //               color: Colors.white,
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     );
                  //   }

                  //   // 🔴 No profile fallback
                  //   if (profile == null) {
                  //     return Text("Empty");
                  //   }

                  //   // ✅ Actual "Latest Post" display
                  //   return Container(
                  //     width: double.infinity,
                  //     margin: EdgeInsets.symmetric(horizontal: 8),
                  //     padding: EdgeInsets.symmetric(
                  //         vertical: 10.h, horizontal: 12.w),
                  //     decoration: BoxDecoration(
                  //       color: Colors.white,
                  //       borderRadius: BorderRadius.circular(6.r),
                  //       boxShadow: [
                  //         BoxShadow(
                  //           color: Colors.black.withOpacity(0.1),
                  //           blurRadius: 1,
                  //           spreadRadius: 1,
                  //           offset: const Offset(2, 2),
                  //         ),
                  //       ],
                  //     ),
                  //     child: CustomTitleText(
                  //       title: "${profile.latestPost ?? "Your Latest Post"}",
                  //       fontSize: 15.sp,
                  //       fontWeight: FontWeight.w600,
                  //       color: const Color(0xff000000).withOpacity(0.6),
                  //     ),
                  //   );
                  // }),

                  // Container(
                  //   width: double.infinity,
                  //   margin: EdgeInsets.symmetric(horizontal: 8),
                  //   decoration: BoxDecoration(
                  //     color: Colors.white,
                  //     borderRadius: BorderRadius.circular(6.r),
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: Colors.black.withValues(alpha: 0.1),
                  //         blurRadius: 1,
                  //         spreadRadius: 1,
                  //         offset: Offset(2, 2), //* X and Y offset
                  //       )
                  //     ],
                  //   ),
                  //   child: CustomTitleText(
                  //     title:
                  //         "Feeling like it’s a lunch on the sun deck kind of day!",
                  //     fontSize: 15.sp,
                  //     fontWeight: FontWeight.w600,
                  //     color: Color(0xff000000).withValues(alpha: 0.60),
                  //   ),
                  // ),

                  SizedBox(
                    height: 8.h,
                  ),

                  //* Interest & Goals
                  // interestAndGoals(userProfileData),
                  /// Interest & Goals Section
                  Obx(() {
                    final user = fetchProfile.profileResponse.value;

                    if (fetchProfile.isProfileDetailsAvailable.value) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (user == null) {
                      return const Center(child: Text("No profile data found"));
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          /// 🟩 JOY ITEMS SECTION
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CustomTitleText(
                                title: "What gives me joy",
                                color: AppColors.primaryColor,
                                padding: const EdgeInsets.only(
                                    bottom: 8.0, top: 8.0),
                              ),
                              Container(
                                width: 180.w,
                                height: 140.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.1),
                                      blurRadius: 1,
                                      spreadRadius: 1,
                                      offset: const Offset(2, 2),
                                    ),
                                  ],
                                ),
                                child: user.joyItems != null &&
                                        user.joyItems!.isNotEmpty
                                    ? ListView.builder(
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 6),
                                        itemCount:
                                            user.joyItems!.length.clamp(0, 4),
                                        itemBuilder: (context, index) {
                                          final joy = user.joyItems![index];
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Flexible(
                                                  child: CustomText(
                                                    text: joy.name ?? '',
                                                    fontSize: 15.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      )
                                    : Center(
                                        child: Text(
                                          "No joy items found",
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                              ),
                            ],
                          ),

                          /// 🟥 STRESSORS SECTION
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CustomTitleText(
                                title: "Stressors",
                                color: AppColors.primaryColor,
                                padding: const EdgeInsets.only(
                                    bottom: 8.0, top: 8.0),
                              ),
                              Container(
                                width: 180.w,
                                height: 140.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.1),
                                      blurRadius: 1,
                                      spreadRadius: 1,
                                      offset: const Offset(2, 2),
                                    ),
                                  ],
                                ),
                                child: user.stressors != null &&
                                        user.stressors!.isNotEmpty
                                    ? ListView.builder(
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 6),
                                        itemCount:
                                            user.stressors!.length.clamp(0, 4),
                                        itemBuilder: (context, index) {
                                          final stress = user.stressors![index];
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                SizedBox(width: 8.w),
                                                Flexible(
                                                  child: CustomText(
                                                    text: stress.name ?? '',
                                                    fontSize: 15.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      )
                                    : Center(
                                        child: Text(
                                          "No stressors found",
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),

                  SizedBox(
                    height: 110.h,
                  ),
                ],
              ),

              //* Profile Picture with Stress Level in Bottom Corner
              Positioned(
                left: 10,
                top: responsiveHelper.responseTop(),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    //*  Profile Avatar
                    GestureDetector(
                      onTap: () {
                        final controller = Get.find<ChangeProfileController>();
                        controller.updateIndex(7);
                      },
                      child: Obx(() {
                        final profile = fetchProfile.profileResponse.value;

                        //  Shimmer while loading profile
                        if (fetchProfile.isProfileDetailsAvailable.value) {
                          return Shimmer.fromColors(
                            baseColor: const Color(0xFFD6F0FA),
                            highlightColor: const Color(0xFFF0F9FF),
                            child: Container(
                              height: 105.h,
                              width: 105.w,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                          );
                        }

                        //  No profile found → default avatar
                        if (profile == null) {
                          return SizedBox(
                            height: 105.h,
                            width: 105.w,
                            child: ClipOval(
                              child: Image.asset(
                                "assets/image/default_avatar.png",
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        }

                        //  Avatar loaded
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
                                        return Image.asset(
                                          "assets/image/default.png",
                                          height: 105.h,
                                          width: 105.w,
                                        );
                                      },
                                    )
                                  : Image.asset(
                                      "assets/image/default.png",
                                      height: 105.h,
                                      width: 105.w,
                                    ),
                            ),
                          ),
                        );
                      }),
                    ),

                    //*  Stress Level Emoji
                    Positioned(
                      bottom: 5,
                      right: 3,
                      child: Obx(() {
                        final profile = fetchProfile.profileResponse.value;
                        final stressLevel = profile?.stressLevel;

                        // 🟡 Show shimmer for emoji while loading
                        if (fetchProfile.isProfileDetailsAvailable.value) {
                          return Shimmer.fromColors(
                            baseColor: const Color(0xFFD6F0FA),
                            highlightColor: const Color(0xFFF0F9FF),
                            child: Container(
                              height: 33.h,
                              width: 33.w,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                          );
                        }

                        if (stressLevel == null) {
                          return const SizedBox();
                        }

                        final stressEmoji = stressLevel.emoji ?? "💆";

                        return Container(
                          height: 33.h,
                          width: 33.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Image.network(
                              stressEmoji,
                              height: 21,
                              width: 21,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.mood, size: 18),
                            ),
                          ),
                        );
                      }),
                    ),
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

  double returnResponsiveSpacing(double width) {
    const double baseWidth = 360.0;
    const double baseSpacing = 19.2;
    const double spacingPer50px = 2.8;

    double difference = width - baseWidth;
    double scale = difference / 50.0;

    return baseSpacing + (scale * spacingPer50px);
  }
}

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Shimmer.fromColors(
        baseColor: const Color(0xFFE0F2F1), // soft greenish base
        highlightColor: const Color(0xFFF5FCFB), // subtle light glow
        period: const Duration(milliseconds: 1200), // smooth shimmer speed
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🟩 Header Bar
            Container(
              height: 180.h,
              color: Colors.white,
            ),

            SizedBox(height: 20.h),

            /// 🟩 Profile Picture
            Center(
              child: Container(
                height: 110.h,
                width: 110.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height: 20.h),

            /// 🟩 Username
            Center(
              child: Container(
                height: 20.h,
                width: 140.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),

            SizedBox(height: 16.h),

            /// 🟩 Bio Box
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: 80.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),

            SizedBox(height: 24.h),

            /// 🟩 Stats Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(2, (index) {
                  return Column(
                    children: [
                      Container(
                        height: 20.h,
                        width: 40.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        height: 14.h,
                        width: 60.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),

            SizedBox(height: 24.h),

            /// 🟩 Joy Items & Stressors
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBox(),
                  _buildBox(),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            /// 🟩 Latest Post
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: 70.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),

            SizedBox(height: 80.h),
          ],
        ),
      ),
    );
  }

  Widget _buildBox() {
    return Container(
      width: 160.w,
      height: 140.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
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
  final String avatarPng;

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
