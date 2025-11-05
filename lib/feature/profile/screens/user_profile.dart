import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:stress_rant/core/components/custom_button.dart';
import 'package:stress_rant/core/utils/gap.dart';

import 'package:stress_rant/feature/follower/controller/follower_controller.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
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

    return Container(
        color: Color(0xffF0F9FF),
        child: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                color: AppColors.primaryColor,
                onRefresh: () async {
                  await profileController.fetchProfileDetails(widget.userId);
                },
                child: Obx(() {
                  if (profileController.isProfileDetailsAvailable.value) {
                    return Center(
                      child: SpinKitSpinningLines(
                        duration: const Duration(seconds: 2),
                        size: 60,
                        color: AppColors.primaryColor,
                      ),
                    );
                    // return Center(
                    //   child: CircularProgressIndicator(),
                    // );
                  }

                  final profile = profileController.profileResponse.value;

                  if (profile == null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("No profile data found"),
                          SizedBox(height: 16),
                          // ElevatedButton(
                          //   onPressed: () {
                          //     profileController
                          //         .fetchProfileDetails(widget.userId);
                          //   },
                          //   child: Text("Retry"),
                          // ),
                        ],
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            //* Background Image
                            Obx(() {
                              final profile =
                                  profileController.profileResponse.value;

                              //  Shimmer while loading
                              if (profile == null) {
                                return Shimmer.fromColors(
                                  baseColor: AppColors.primaryColor,
                                  highlightColor: AppColors.primaryColordark,
                                  child: Container(
                                    height: 200.h,
                                    width: double.infinity,
                                    color: Colors.white,
                                  ),
                                );
                              }

                              // Show cover image (from API or default)
                              final coverToShow = (profile.cover != null &&
                                      profile.cover!.isNotEmpty)
                                  ? profile.cover!
                                  : "assets/image/profile_background.png";

                              // Network or asset based on source
                              return Stack(
                                children: [
                                  coverToShow.startsWith('http')
                                      ? Image.network(
                                          coverToShow,
                                          height: 200.h,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                          loadingBuilder: (context, child,
                                              loadingProgress) {
                                            if (loadingProgress == null)
                                              return child;
                                            return Shimmer.fromColors(
                                              baseColor: AppColors.primaryColor,
                                              highlightColor:
                                                  AppColors.primaryColordark,
                                              child: Container(
                                                height: 200.h,
                                                width: double.infinity,
                                                color: Colors.white,
                                              ),
                                            );
                                          },
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return Image.asset(
                                              "assets/image/profile_background.png",
                                              height: 200.h,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            );
                                          },
                                        )
                                      : Image.asset(
                                          coverToShow,
                                          height: 200.h,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),

                                  // Back Button (optional)
                                  Positioned(
                                    top: 50.h,
                                    left: 16.w,
                                    child: GestureDetector(
                                      // onTap: () => Get.back(),
                                      onTap: () {
                                        final homeController =
                                            Get.find<ChangeHomeController>();
                                        if (homeController.currentIndex.value ==
                                            4) {
                                          // if you want to go back to home after profile
                                          homeController.updateIndex(0);
                                        } else {
                                          homeController.updateIndex(1);
                                        }
                                      },

                                      child: Image.asset(
                                        'assets/image/arrownon.png',
                                        width: 20,
                                        height: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),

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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        statItem(
                                            "${profile.stats?.followers ?? 0}",
                                            "Followers"),
                                        SizedBox(width: 20.w),
                                        statItem(
                                            "${profile.stats?.following ?? 0}",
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
                                      final isFollowing = followController
                                          .isFollowing(widget.userId);

                                      return Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 16),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      CustomText(
                                                        text:
                                                            profile.username ??
                                                                "No username",
                                                        fontSize: 20.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: Colors.black,
                                                      ),
                                                      // SizedBox(height: 4.h),
                                                      // CustomText(
                                                      //   text:
                                                      //       profile.email ?? "",
                                                      //   fontSize: 14.sp,
                                                      //   fontWeight:
                                                      //       FontWeight.w400,
                                                      //   color: Colors.grey,
                                                      // ),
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
                                                  child:
                                                      CircularProgressIndicator(
                                                          strokeWidth: 2),
                                                )
                                              : CustomButton2(
                                                  onTap: () async {
                                                    if (isFollowing) {
                                                      await followController
                                                          .unfollowUser(
                                                              widget.userId);
                                                    } else {
                                                      await followController
                                                          .followUser(
                                                              widget.userId);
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
                                                      ? Colors.grey
                                                          .withOpacity(0.4)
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(width: 16.w),
                                ],
                              ),
                            ),

                            gapH40,

                            // Bio Section
                            _buildSectionTitle("Bio", width),
                            gapH4,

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
                            gapH12,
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
                              border:
                                  Border.all(color: Colors.white, width: 3.w),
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
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return CircularProgressIndicator(
                                    color: AppColors.primaryColor,
                                  );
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
            ),
          ],
        ));
  }

// latest post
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

    final firstPost = posts.first;

    if (firstPost is UserPost2) {
      return _buildPostItem(firstPost);
    }

    return const SizedBox();

    // return ListView.builder(
    //   shrinkWrap: true,
    //   physics: NeverScrollableScrollPhysics(),
    //   itemCount: posts.length,
    //   itemBuilder: (context, index) {
    //     final post = posts[index];
    //     if (post is UserPost2) {
    //       return _buildPostItem(post);
    //     } else {
    //       // Agar type match nahi karta toh skip karo
    //       return SizedBox();
    //     }
    //   },
    // );
  }

  Widget _buildSectionTitle(String title, double width) {
    return Padding(
      // padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomText(
            text: title,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColordark,
          ),
        ],
      ),
    );
  }

  Widget _buildPostItem(UserPost2 post) {
    return Container(
      width: double.infinity,
      // margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      margin: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 10.h),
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
              (post.userStressLevel?.emoji != null &&
                      post.userStressLevel!.emoji!.isNotEmpty)
                  ? (post.userStressLevel!.emoji!.startsWith("http")
                      ? Image.network(
                          post.userStressLevel!.emoji!,
                          width: 23,
                          height: 23,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Image.asset(
                            "assets/image/default.png",
                            width: 23,
                            height: 23,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Container(
                          width: 32,
                          height: 32,
                          color: Colors.white,
                          alignment: Alignment.center,
                          child: Text(
                            post.userStressLevel!.emoji ?? "unknown",
                            style: const TextStyle(
                              fontSize: 22,
                              color: Colors.black,
                            ),
                          ),
                        ))
                  : Image.asset(
                      "assets/image/default.png",
                      width: 23,
                      height: 23,
                      fit: BoxFit.cover,
                    ),
              // Username
              Expanded(
                child: Center(
                  child: Text(
                    post.stressorName,
                    style: TextStyle(
                      decoration: TextDecoration.none,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColordark.withOpacity(0.75),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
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

          SizedBox(height: 10.h),

          // ===== Post Text =====

          // Center(
          //   child: Text(
          //     post.title,
          //     style: TextStyle(
          //       fontSize: 16.sp,
          //       fontWeight: FontWeight.w600,
          //       color: Colors.black,
          //     ),
          //   ),
          // ),
          Center(
            child: Text(
              post.content,
              style: TextStyle(
                decoration: TextDecoration.none,
                fontSize: 13.sp,
                color: Colors.black.withOpacity(0.75),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // SizedBox(height: 6.h),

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
                      decoration: TextDecoration.none,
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
                      decoration: TextDecoration.none,
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ),
                  // SizedBox(width: 6.w),
                  // Icon(
                  //   Icons.more_horiz,
                  //   size: 16.w,
                  //   color: Colors.grey,
                  // ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ignore: unused_element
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
            decoration: TextDecoration.none,
            color: Colors.black.withOpacity(0.6),
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

// class UserProfileScreen extends StatefulWidget {
//   final String userId;

//   const UserProfileScreen({super.key, required this.userId});

//   @override
//   State<UserProfileScreen> createState() => _UserProfileScreenState();
// }

// class _UserProfileScreenState extends State<UserProfileScreen> {
//   late final UserProfileController2 profileController;
//   late final FollowController followController;

//   @override
//   void initState() {
//     super.initState();

//     if (Get.isRegistered<UserProfileController2>()) {
//       profileController = Get.find<UserProfileController2>();
//     } else {
//       profileController = Get.put(UserProfileController2());
//     }

//     if (Get.isRegistered<FollowController>()) {
//       followController = Get.find<FollowController>();
//     } else {
//       followController = Get.put(FollowController());
//     }

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       profileController.fetchProfileDetails(widget.userId);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.sizeOf(context).width;

//     return Scaffold(
//       backgroundColor: Color(0xffF0F9FF),
//       body: RefreshIndicator(
//         color: AppColors.primaryColor,
//         onRefresh: () async {
//           await profileController.fetchProfileDetails(widget.userId);
//         },
//         child: Obx(() {
//           if (profileController.isProfileDetailsAvailable.value) {
//             return Center(
//               child: CircularProgressIndicator(),
//             );
//           }

//           final profile = profileController.profileResponse.value;

//           if (profile == null) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text("No profile data found"),
//                   SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: () {
//                       profileController.fetchProfileDetails(widget.userId);
//                     },
//                     child: Text("Retry"),
//                   ),
//                 ],
//               ),
//             );
//           }

//           return SingleChildScrollView(
//             child: Stack(
//               children: [
//                 Column(
//                   children: [
//                     //* Background Image
//                     Obx(() {
//                       final profile = profileController.profileResponse.value;

//                       // 🟡 Shimmer while loading
//                       if (profile == null) {
//                         return Shimmer.fromColors(
//                           baseColor: const Color(0xFFD6F0FA),
//                           highlightColor: const Color(0xFFF0F9FF),
//                           child: Container(
//                             height: 200.h,
//                             width: double.infinity,
//                             color: Colors.white,
//                           ),
//                         );
//                       }

//                       // 🟢 Show cover image (from API or default)
//                       final coverToShow =
//                           (profile.cover != null && profile.cover!.isNotEmpty)
//                               ? profile.cover!
//                               : "assets/image/profile_background.png";

//                       // 🖼 Network or asset based on source
//                       return Stack(
//                         children: [
//                           coverToShow.startsWith('http')
//                               ? Image.network(
//                                   coverToShow,
//                                   height: 200.h,
//                                   width: double.infinity,
//                                   fit: BoxFit.cover,
//                                   loadingBuilder:
//                                       (context, child, loadingProgress) {
//                                     if (loadingProgress == null) return child;
//                                     return Shimmer.fromColors(
//                                       baseColor: Colors.grey.shade300,
//                                       highlightColor: Colors.grey.shade100,
//                                       child: Container(
//                                         height: 200.h,
//                                         width: double.infinity,
//                                         color: Colors.white,
//                                       ),
//                                     );
//                                   },
//                                   errorBuilder: (context, error, stackTrace) {
//                                     return Image.asset(
//                                       "assets/image/profile_background.png",
//                                       height: 200.h,
//                                       width: double.infinity,
//                                       fit: BoxFit.cover,
//                                     );
//                                   },
//                                 )
//                               : Image.asset(
//                                   coverToShow,
//                                   height: 200.h,
//                                   width: double.infinity,
//                                   fit: BoxFit.cover,
//                                 ),

//                           // 🔙 Back Button (optional)
//                           Positioned(
//                             top: 50.h,
//                             left: 16.w,
//                             child: GestureDetector(
//                               onTap: () => Get.back(),
//                               child: Image.asset(
//                                 'assets/image/arrownon.png',
//                                 width: 20,
//                                 height: 20,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//                         ],
//                       );
//                     }),

//                     // Stack(
//                     //   children: [
//                     //     Image.asset(
//                     //       "assets/image/profile_background.png",
//                     //       height: 200.h,
//                     //       width: 440.w,
//                     //       fit: BoxFit.cover,
//                     //     ),
//                     //     Positioned(
//                     //       top: 50.h,
//                     //       left: 16.w,
//                     //       child: GestureDetector(
//                     //         onTap: () {
//                     //           Get.back();
//                     //         },
//                     //         child: Image.asset(
//                     //           'assets/image/arrownon.png',
//                     //           width: 20,
//                     //           height: 20,
//                     //           color: Colors.black,
//                     //         ),
//                     //       ),
//                     //     ),
//                     //   ],
//                     // ),

//                     SizedBox(height: 8.h),

//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: Padding(
//                         padding: const EdgeInsets.only(right: 16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Row(
//                               mainAxisSize: MainAxisSize.min,
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 statItem("${profile.stats?.followers ?? 0}",
//                                     "Followers"),
//                                 SizedBox(width: 20.w),
//                                 statItem("${profile.stats?.following ?? 0}",
//                                     "Following"),
//                                 SizedBox(width: 16.w),
//                                 CustomOutlineButton(
//                                   text: "Send Gift",
//                                   width: 96.26.w,
//                                   height: 34.45.h,
//                                   textFontSize: 15.sp,
//                                   borderRadius: 6.r,
//                                   textFontWeight: FontWeight.w400,
//                                   color: const Color(0xff29605E),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 12.h),
//                             Obx(() {
//                               final isLoading =
//                                   followController.isLoading.value;
//                               final isFollowing =
//                                   followController.isFollowing(widget.userId);

//                               return Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Expanded(
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(left: 16),
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               CustomText(
//                                                 text: profile.username ??
//                                                     "No username",
//                                                 fontSize: 20.sp,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Colors.black,
//                                               ),
//                                               SizedBox(height: 4.h),
//                                               CustomText(
//                                                 text: profile.email ?? "",
//                                                 fontSize: 14.sp,
//                                                 fontWeight: FontWeight.w400,
//                                                 color: Colors.grey,
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   isLoading
//                                       ? const SizedBox(
//                                           width: 25,
//                                           height: 25,
//                                           child: CircularProgressIndicator(
//                                               strokeWidth: 2),
//                                         )
//                                       : CustomButton2(
//                                           onTap: () async {
//                                             if (isFollowing) {
//                                               await followController
//                                                   .unfollowUser(widget.userId);
//                                             } else {
//                                               await followController
//                                                   .followUser(widget.userId);
//                                             }
//                                             await profileController
//                                                 .fetchProfileDetails(
//                                                     widget.userId);
//                                           },
//                                           text: isFollowing
//                                               ? "Following"
//                                               : "Follow",
//                                           width: 85.w,
//                                           height: 35.h,
//                                           textFontSize: 13,
//                                           borderRadius: 6.r,
//                                           backgroundColor: isFollowing
//                                               ? Colors.grey.withOpacity(0.4)
//                                               : AppColors.primaryColor,
//                                         ),
//                                   SizedBox(width: 10.w),
//                                   CustomOutlineButton(
//                                     text: "Message",
//                                     width: 90.w,
//                                     height: 35.h,
//                                     textFontSize: 13,
//                                     borderRadius: 6.r,
//                                     textFontWeight: FontWeight.w400,
//                                     color: const Color(0xff29605E),
//                                   ),
//                                 ],
//                               );
//                             })
//                           ],
//                         ),
//                       ),
//                     ),

//                     // User Info and Action Buttons
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           SizedBox(width: 16.w),
//                           // Wrap(
//                           //   spacing: 4.w,
//                           //   runSpacing: 8.h,
//                           //   children: [
//                           //     Obx(() {
//                           //       final isFollowing = profile.isFollowing;

//                           //       if (isFollowing) {
//                           //         return CustomButton(
//                           //           onTap: () {
//                           //             // Unfollow logic
//                           //             followController.unfollowUser(widget.userId);
//                           //             profileController.refreshProfile();
//                           //           },
//                           //           text: "Following",
//                           //           width: 95.w,
//                           //           height: 35.h,
//                           //           textFontSize: 13,
//                           //           textFontWeight: FontWeight.w500,
//                           //           borderRadius: 6.r,
//                           //         );
//                           //       }

//                           //       return CustomButton(
//                           //         onTap: () async {
//                           //           await followController.followUser(widget.userId);
//                           //           profileController.refreshProfile();
//                           //         },
//                           //         text: "Follow",
//                           //         width: 85.w,
//                           //         height: 35.h,
//                           //         textFontSize: 13,
//                           //         textFontWeight: FontWeight.w400,
//                           //         borderRadius: 6.r,
//                           //       );
//                           //     }),
//                           //     CustomOutlineButton(
//                           //       onTap: () {
//                           //         // Message logic
//                           //       },
//                           //       text: "Message",
//                           //       width: 90.w,
//                           //       height: 35.h,
//                           //       textFontSize: 13,
//                           //       borderRadius: 6.r,
//                           //       textFontWeight: FontWeight.w400,
//                           //       color: const Color(0xff29605E),
//                           //     ),
//                           //   ],
//                           // ),
//                         ],
//                       ),
//                     ),

//                     gapH40,

//                     // Bio Section
//                     _buildSectionTitle("Bio", width),
//                     gapH4,

//                     Container(
//                       width: double.infinity,
//                       margin: EdgeInsets.symmetric(horizontal: 16.w),
//                       padding: EdgeInsets.all(12.w),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(6.r),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 1,
//                             spreadRadius: 1,
//                             offset: Offset(2, 2),
//                           )
//                         ],
//                       ),
//                       child: CustomText(
//                         text: profile.bio?.isNotEmpty == true
//                             ? profile.bio!
//                             : "No bio available",
//                         fontSize: 15.sp,
//                         fontWeight: FontWeight.w400,
//                         color: Color(0xff000000).withOpacity(0.60),
//                       ),
//                     ),

//                     SizedBox(height: 16.h),

//                     // Latest Posts Section
//                     _buildSectionTitle("Latest Posts", width),
//                     gapH12,
//                     _buildPostsList(profile.posts),

//                     SizedBox(height: 30.h),
//                   ],
//                 ),

//                 // Profile Picture
//                 Positioned(
//                   left: 16.w,
//                   top: 140.h,
//                   child: Container(
//                     height: 105.h,
//                     width: 105.w,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Color(0xffEEf0f8),
//                       border: Border.all(color: Colors.white, width: 3.w),
//                     ),
//                     child: ClipOval(
//                       child: Image.network(
//                         profile.avatar?.isNotEmpty == true
//                             ? profile.avatar!
//                             : "https://via.placeholder.com/150",
//                         width: 108.w,
//                         height: 108.h,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Icon(Icons.person,
//                               size: 50.w, color: Colors.grey);
//                         },
//                         loadingBuilder: (context, child, loadingProgress) {
//                           if (loadingProgress == null) return child;
//                           return CircularProgressIndicator();
//                         },
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         }),
//       ),
//     );
//   }

// // latest post
//   Widget _buildPostsList(List<dynamic> posts) {
//     if (posts.isEmpty) {
//       return Container(
//         width: double.infinity,
//         margin: EdgeInsets.symmetric(horizontal: 16.w),
//         padding: EdgeInsets.all(16.w),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(6.r),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 1,
//               spreadRadius: 1,
//               offset: Offset(2, 2),
//             )
//           ],
//         ),
//         child: Center(
//           child: CustomText(
//             text: "No posts yet",
//             fontSize: 15.sp,
//             fontWeight: FontWeight.w400,
//             color: Colors.grey,
//           ),
//         ),
//       );
//     }

//     final firstPost = posts.first;

//     if (firstPost is UserPost2) {
//       return _buildPostItem(firstPost);
//     }

//     return const SizedBox();

//     // return ListView.builder(
//     //   shrinkWrap: true,
//     //   physics: NeverScrollableScrollPhysics(),
//     //   itemCount: posts.length,
//     //   itemBuilder: (context, index) {
//     //     final post = posts[index];
//     //     if (post is UserPost2) {
//     //       return _buildPostItem(post);
//     //     } else {
//     //       // Agar type match nahi karta toh skip karo
//     //       return SizedBox();
//     //     }
//     //   },
//     // );
//   }

//   Widget _buildSectionTitle(String title, double width) {
//     return Padding(
//       // padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//       padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 8.h),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CustomText(
//             text: title,
//             fontSize: 18.sp,
//             fontWeight: FontWeight.w600,
//             color: AppColors.primaryColordark,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPostItem(UserPost2 post) {
//     return Container(
//       width: double.infinity,
//       // margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//       margin: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 10.h),
//       padding: EdgeInsets.all(12.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10.r),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 2,
//             spreadRadius: 1,
//             offset: Offset(1, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ===== Top Row (Username + Share Icon) =====
//           Row(
//             children: [
//               // Username
//               Expanded(
//                 child: Text(
//                   post.stressorName,
//                   style: TextStyle(
//                     fontSize: 13.sp,
//                     fontWeight: FontWeight.w600,
//                     color: const Color(0xff29605E),
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//               // Share Icon
//               Icon(
//                 Icons.share_outlined,
//                 color: const Color(0xff29605E),
//                 size: 16.w,
//               ),
//             ],
//           ),

//           SizedBox(height: 4.h),

//           // ===== Post Text =====

//           Center(
//             child: Text(
//               post.title,
//               style: TextStyle(
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ),
//           ),
//           SizedBox(height: 4.h),
//           Center(
//             child: Text(
//               post.content,
//               style: TextStyle(
//                 fontSize: 13.sp,
//                 color: Colors.black.withOpacity(0.75),
//               ),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),

//           SizedBox(height: 8.h),

//           // ===== Bottom Row (Comments + Time + Menu) =====
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Comment count (left side)
//               Row(
//                 children: [
//                   Image.asset(
//                     'assets/image/Vector2.png',
//                     width: 18,
//                     height: 18,
//                   ),
//                   SizedBox(width: 4.w),
//                   Text(
//                     "${post.commentsCount}",
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       color: Colors.black.withOpacity(0.6),
//                     ),
//                   ),
//                 ],
//               ),

//               // Right side (time + 3 dots)
//               Row(
//                 children: [
//                   Text(
//                     post.createdAtFormatted,
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       color: Colors.grey,
//                     ),
//                   ),
//                   SizedBox(width: 6.w),
//                   Icon(
//                     Icons.more_horiz,
//                     size: 16.w,
//                     color: Colors.grey,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // ignore: unused_element
//   Color _parseColor(String colorString) {
//     try {
//       return Color(int.parse(colorString.replaceAll('#', '0xFF')));
//     } catch (e) {
//       return Colors.blue; // Default color
//     }
//   }

//   Widget statItem(String value, String label) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: GoogleFonts.dmSans(
//             fontWeight: FontWeight.w700,
//             fontSize: 19.sp,
//             color: Color(0xff29605E),
//           ),
//         ),
//         Text(
//           label,
//           style: GoogleFonts.dmSans(
//             color: Colors.black.withOpacity(0.6),
//             fontSize: 14.sp,
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//       ],
//     );
//   }
// }
