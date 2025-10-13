import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/follower/controller/follower_controller.dart';
import 'package:stress_rant/feature/profile/controller/update_stress_controller.dart';
import 'package:stress_rant/feature/profile/screens/edit_profile.dart';
import 'package:stress_rant/feature/profile/screens/my_active.dart';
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
  final progressController = Get.find<ProgressController>();

  //* Added binding
  final controller = Get.find<ChangeProfileController>();

  final profileController = Get.find<ProfileController>();

  final iconController = Get.find<IconStyleDropdownController>();

  final barController = Get.put(BarController());

  final fetchProfile = Get.put(FetchProfileController());

  final fetchIcons = Get.put(StressorIconController());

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
                                    Image.asset(
                                      "assets/icons/edit.png",
                                      height: 25.h,
                                      width: 25.w,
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
                  Image.asset(
                    "assets/image/profile_background.png",
                    height: 200.h,
                    width: 440.w,
                    fit: BoxFit.cover,
                  ),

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

                              // SizedBox(height: 8.h),
                              // Padding(
                              //   padding: const EdgeInsets.only(left: 16.0),
                              //   child: CustomButton(
                              //     onTap: () {
                              //       debugPrint(
                              //           "${barController.selectedIndex.value}");
                              //       //fetchProfile.fetchProfileDetails();
                              //     },
                              //     text: "Follow",
                              //     width: 90.w,
                              //     height: 30.h,
                              //     textFontSize: 15.sp,
                              //     textFontWeight: FontWeight.w400,
                              //     borderRadius: 6.r,
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Wrap(
                          spacing: 4.w,
                          runSpacing: 8.h,
                          children: [
                            // Obx(() {
                            //   final isFollowing =
                            //       followController.isFollowing(profileUserId);

                            //   // Agar follow already ho gaya, button disable aur text change
                            //   if (isFollowing) {
                            //     return CustomButton(
                            //       onTap: () {}, // disable
                            //       text: "Following",
                            //       width: 95.w,
                            //       height: 35.h,
                            //       textFontSize: 13,
                            //       textFontWeight: FontWeight.w500,
                            //       borderRadius: 6.r,
                            //       // backgroundColor: Colors.grey.withOpacity(0.4),
                            //     );
                            //   }

                            //   // Agar follow nahi hua, to allow follow action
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

                            // CustomButton(
                            //   onTap: () {
                            //     debugPrint(
                            //         "${barController.selectedIndex.value}");
                            //     //fetchProfile.fetchProfileDetails();
                            //   },
                            //   text: "Follow",
                            //   width: 85.w,
                            //   height: 35.h,
                            //   textFontSize: 13,
                            //   textFontWeight: FontWeight.w400,
                            //   borderRadius: 6.r,
                            // ),
                            // CustomOutlineButton(
                            //   text: "Message",
                            //   width: 90.w,
                            //   height: 35.h,
                            //   textFontSize: 13,
                            //   borderRadius: 6.r,
                            //   textFontWeight: FontWeight.w400,
                            //   color: const Color(0xff29605E),
                            // ),
                            CustomOutlineButton(
                              onTap: () {
                                Get.to(() => MyActivityScreen());
                              },
                              text: "My Activity",
                              width: 90.w,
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

                    if (fetchProfile.isProfileDetailsAvailable.value) {
                      return CircularProgressIndicator();
                    }

                    if (profile == null) {
                      return Text("No profile found");
                    }

                    return Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 1,
                            spreadRadius: 1,
                            offset: Offset(2, 2), //* X and Y offset
                          )
                        ],
                      ),
                      child: CustomTitleText(
                        title: "${profile.bio ?? "Your Bio"}",
                        // "Dog lover, taking each day one by one. Mental health warrior, here to encourage others not to give up and to keep going because it gets better.",
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff000000).withValues(alpha: 0.60),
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
                      title: "StressTemp",
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                      padding: EdgeInsets.only(
                          bottom: 8.0, top: 8.0, left: width / 2.5),
                    ),
                  ),

                  SizedBox(
                    height: 35.h,
                  ),

                  Obx(() {
                    final icons =
                        fetchIcons.profileResponse.value?.stressorIcons;

                    if (icons == null) return const SizedBox();

                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        //* Base container
                        Container(
                          height: 50.h,
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(horizontal: 8.r),
                          decoration: BoxDecoration(
                            color: Color(0xffABDAE2),
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                        ),

                        //* Vertical bars
                        //* Inside your Stack with vertical bars
                        for (int i = 0; i < icons.length; i++)
                          Positioned(
                            top: -36,
                            left: 16.0 + (i * returnResponsiveSpacing(width)),
                            child: Column(
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: [
                                    // 👆 Bubble (only show when selected)
                                    Obx(() => barController
                                                .selectedIndex.value ==
                                            i
                                        ? Positioned(
                                            top:
                                                -30, // bubble ko icon ke upar shift karne ke liye
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 8, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.2),
                                                    blurRadius: 4,
                                                    offset: Offset(0, 2),
                                                  ),
                                                ],
                                              ),
                                              child: Text(
                                                i < fakeStressorNames.length
                                                    ? fakeStressorNames[i]
                                                    : 'Stressor ${i + 1}',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          )
                                        : const SizedBox()),

                                    // 👇 Icon
                                    GestureDetector(
                                      onTap: () async {
                                        barController.selectBar(i);
                                        updateProfileIconStyle
                                            .updateStressIconStyle();
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: barController
                                                        .selectedIndex.value ==
                                                    i
                                                ? Colors.blueAccent
                                                : Colors.transparent,
                                            width: 2,
                                          ),
                                        ),
                                        child: Image.network(
                                          icons[i].stressorUrl,
                                          height: 20.h,
                                          width: 20.w,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Icon(Icons.error,
                                                      size: 20,
                                                      color: Colors.red),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 3.h),

                                // 👇 Stick/Bar
                                GestureDetector(
                                  onTap: () async {
                                    barController.selectBar(i);
                                    updateProfileIconStyle
                                        .updateStressIconStyle();
                                  },
                                  child: Container(
                                    height: 60.h,
                                    width: 5.w,
                                    decoration: BoxDecoration(
                                      color: Color(0xffABDAE2),
                                      borderRadius: BorderRadius.circular(2.r),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          spreadRadius: 0.5,
                                          blurRadius: 2.5,
                                          offset: Offset(0, 2.7),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        //* Circular button that moves on bar tap
                        Obx(() {
                          return AnimatedPositioned(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            top: 7.5,
                            left: 18 +
                                (barController.selectedIndex.value *
                                    returnResponsiveSpacing(width)) -
                                10,
                            child: GestureDetector(
                              onTap: () {
                                //* Optional: action on button tap
                                debugPrint("Heart button tapped");
                              },
                              child: Image.asset(
                                "assets/image/heart_image.png",
                                height: 40.38.h,
                                width: 41.w,
                              ),
                            ),
                          );
                        }),
                      ],
                    );
                  }),

                  SizedBox(
                    height: 8.h,
                  ),

                  CustomTitleText(
                    title: "Latest Post",
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                    padding: EdgeInsets.only(
                        bottom: 8.0, top: 8.0, left: width / 2.5),
                  ),

                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 1,
                          spreadRadius: 1,
                          offset: Offset(2, 2), //* X and Y offset
                        )
                      ],
                    ),
                    child: CustomTitleText(
                      title:
                          "Feeling like it’s a lunch on the sun deck kind of day!",
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff000000).withValues(alpha: 0.60),
                    ),
                  ),

                  SizedBox(
                    height: 8.h,
                  ),

                  //* Interest & Goals
                  interestAndGoals(),

                  SizedBox(
                    height: 110.h,
                  ),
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
                                      avatarUrl!,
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

  Widget interestAndGoals() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomTitleText(
                title: "What gives me joy",
                color: AppColors.primaryColor,
                padding: EdgeInsets.only(bottom: 8.0, top: 8.0),
              ),
              Container(
                width: 180.w,
                height: 140.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      // Adjust shadow color
                      blurRadius: 1,
                      // Spread of blur
                      spreadRadius: 1,
                      // Spread of shadow
                      offset: Offset(2, 2), // X and Y offset
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Family Time",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Skating",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Reading",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Gardening",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                  ],
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomTitleText(
                title: "Stressors",
                color: AppColors.primaryColor,
                padding: EdgeInsets.only(bottom: 8.0, top: 8.0),
              ),

              Container(
                width: 180.w,
                height: 140.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      // Adjust shadow color
                      blurRadius: 1,
                      // Spread of blur
                      spreadRadius: 1,
                      // Spread of shadow
                      offset: Offset(2, 2), // X and Y offset
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Family",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "politics",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Relationships",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Chronic lllness",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                  ],
                ),
              )

              // Container(
              //   padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              //   width: 245.w,
              //   height: 140.h,
              //   decoration: BoxDecoration(
              //       color: Colors.white,
              //       borderRadius: BorderRadius.circular(6.r),
              //       boxShadow: [
              //         BoxShadow(
              //           color: Colors.black.withValues(alpha: 0.1),
              //           // Adjust shadow color
              //           blurRadius: 1,
              //           spreadRadius: 1,
              //           offset: Offset(2, 2),
              //         ),
              //       ]),
              //   child: Stack(
              //     children: [
              //       Column(
              //         children: [
              //           Align(
              //             alignment: AlignmentDirectional.centerStart,
              //             child: CustomText(
              //                 text: "2025 Goals Progress",
              //                 fontSize: 15.sp,
              //                 fontWeight: FontWeight.w600,
              //                 color: Colors.black),
              //           ),
              //           SizedBox(
              //             height: 4.h,
              //           ),
              //           Align(
              //             alignment: AlignmentDirectional.centerStart,
              //             child: CustomText(
              //               text: "300/365 Good Days",
              //               fontSize: 14.sp,
              //               fontWeight: FontWeight.w400,
              //               color: Color(0xff29605E),
              //             ),
              //           ),
              //         ],
              //       ),
              //       Positioned(
              //           bottom: 0,
              //           right: 0,
              //           child: ValueListenableBuilder<double>(
              //             valueListenable: progressController.progressNotifier,
              //             builder: (context, value, child) {
              //               return SimpleCircularProgressBar(
              //                 progressColors: [
              //                   Color(0xFFABDAE2),
              //                   Color(0xFFABDAE2)
              //                 ],
              //                 // Use solid color instead of gradient
              //                 backColor:
              //                     Color(0xff476BA4).withValues(alpha: 0.2),
              //                 maxValue: 365,
              //                 size: 75,
              //                 onGetText: (value) {
              //                   return Text(
              //                     "${value.toInt()} / 365",
              //                     style: GoogleFonts.dmSans(
              //                         color: Colors.black,
              //                         fontSize: 14.98.sp,
              //                         fontWeight: FontWeight.w600),
              //                   );
              //                 },
              //                 progressStrokeWidth: 6,
              //                 backStrokeWidth: 6,
              //                 animationDuration: 1,
              //                 valueNotifier:
              //                     progressController.progressNotifier,
              //               );
              //             },
              //           )),
              //     ],
              //   ),
              // ),
            ],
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
