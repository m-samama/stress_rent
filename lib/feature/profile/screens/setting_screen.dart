import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/size_config.dart';
import 'package:stress_rant/feature/auth/screens/sign_in_screen.dart';
import 'package:stress_rant/feature/bottom_nav/widgets/bottom_nav_btn.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/profile/controller/logout_controller.dart';
import 'package:stress_rant/feature/profile/screens/about_screen.dart';
import 'package:stress_rant/feature/profile/screens/account_details.dart';
import 'package:stress_rant/feature/profile/screens/help_screen.dart';
import 'package:stress_rant/feature/profile/screens/profile_screen.dart';
import 'package:stress_rant/feature/profile/screens/purchase_premium_featre.dart';
import '../../../../core/components/custom_button.dart';
import '../../../../core/components/custom_outline_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/utils/app_colors.dart';
import '../../bottom_nav/controller/bottom_nav_controller.dart';
import '../controller/change_profile_controller.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({super.key});
  final profileController = Get.find<ChangeProfileController>();
  final navController = Get.find<BottomNavController>();

  final controller = Get.find<ChangeProfileController>();
  final logoutController = Get.put(LogoutController());

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

    double width = MediaQuery.sizeOf(context).width;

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
                ],
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 24.h,
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(ProfileScreen());
                    },
                    child: Icon(Icons.arrow_back_ios_sharp),
                  ),
                  SizedBox(
                    width: width / 3.4,
                  ),
                  CustomText(
                    text: "Settings",
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff000000),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 16.h,
            ),

            Divider(
              color: Colors.grey.withOpacity(0.60),
            ),

            //* Account details
            settingActionButtons(
              makeAction: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => AccountDetails()));
                // controller.updateIndex(3);
                debugPrint("++++++++++++++++++++++++++++++++You have clicked");
              },
              iconImage: "assets/icons/account_details.png",
              text: "Account Details",
            ),

            Divider(
              color: Colors.grey.withOpacity(0.60),
            ),

            settingActionButtons(
                makeAction: () {
                  // controller.updateIndex(4);
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => AboutScreen()));
                },
                iconImage: "assets/icons/about.png",
                text: "About"),
            Divider(
              color: Colors.grey.withOpacity(0.60),
            ),
            settingActionButtons(
                makeAction: () {
                  // controller.updateIndex(4);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PremiumFeaturesPage()));
                },
                iconImage: "assets/image/VectorEnable.png",
                text: "Enable Premium Features"),
            Divider(
              color: Colors.grey.withOpacity(0.60),
            ),
            settingActionButtons(
                makeAction: () {
                  // controller.updateIndex(5);
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => HelpScreen()));
                },
                iconImage: "assets/icons/help.png",
                text: "Help"),
            Divider(
              color: Colors.grey.withOpacity(0.60),
            ),

            SizedBox(
              height: 320.h,
            ),

            //* Log out
            GestureDetector(
                onTap: () {
                  //todo
                  Get.dialog(
                    Dialog(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        height: 190,
                        width: 390.w,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: 16.h,
                            ),
                            Image.asset(
                              "assets/icons/sign_out.png",
                              height: 40.h,
                              width: 36.w,
                            ),
                            SizedBox(
                              height: 16.h,
                            ),
                            CustomText(
                              text: "Are you sure want to sign out?",
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff000000),
                            ),
                            SizedBox(
                              height: 16.h,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomOutlineButton(
                                  onTap: () {
                                    Get.back();
                                  },
                                  text: "NO",
                                  width: 150.w,
                                  height: 50.h,
                                  textFontSize: 15.sp,
                                  borderRadius: 6.r,
                                  textFontWeight: FontWeight.w400,
                                  color: Color(0xff29605E),
                                ),
                                SizedBox(
                                  width: 16.w,
                                ),
                                CustomButton(
                                  onTap: () async {
                                    await logoutController.logoutUser();
                                  },
                                  text: "YES",
                                  width: 150.w,
                                  height: 50.h,
                                  textFontSize: 15.sp,
                                  textFontWeight: FontWeight.w400,
                                  borderRadius: 6.r,
                                  child: Obx(() {
                                    return logoutController.isLoggingOut.value
                                        ? const CircularProgressIndicator(
                                            color: Colors.white)
                                        : Text(
                                            "YES",
                                            style: GoogleFonts.dmSans(
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                            ),
                                          );
                                  }),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 16.h,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: double.infinity,
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "assets/icons/sign_out.png",
                            height: 24.h,
                            width: 22.w,
                          ),
                          SizedBox(width: 8.w),
                          CustomText(
                            text: "Sign out",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffFF0000),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  /// ✅ Reusable Bottom Nav Widget
  Widget _buildBottomNavBar() {
    return Obx(
      () => Container(
        width: AppSizes.screenWidth,
        height: AppSizes.blockSizeHorizontal * 20,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              left: AppSizes.blockSizeHorizontal * 3,
              right: AppSizes.blockSizeHorizontal * 3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  BottomNavBtn(
                    icon: "assets/icons/selected_home.png",
                    unSelectedIcon: "assets/icons/home.png",
                    currentIndex: navController.currentIndex.value,
                    index: 0,
                    bottomText: "Home",
                    onPressed: navController.updateIndex,
                  ),
                  BottomNavBtn(
                    icon: "assets/icons/selected_search.png",
                    unSelectedIcon: "assets/icons/search.png",
                    currentIndex: navController.currentIndex.value,
                    index: 1,
                    bottomText: "Explore",
                    onPressed: navController.updateIndex,
                  ),
                  SizedBox(width: AppSizes.blockSizeHorizontal * 12),
                  BottomNavBtn(
                    icon: "assets/icons/selected_message.png",
                    unSelectedIcon: "assets/icons/message.png",
                    currentIndex: navController.currentIndex.value,
                    index: 3,
                    bottomText: "Chat",
                    onPressed: navController.updateIndex,
                  ),
                  BottomNavBtn(
                    icon: "assets/icons/selected_profile.png",
                    unSelectedIcon: "assets/icons/profile.png",
                    currentIndex: navController.currentIndex.value,
                    index: 4,
                    bottomText: "Profile",
                    onPressed: navController.updateIndex,
                  ),
                ],
              ),
            ),

            /// Indicator
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              top: -AppSizes.blockSizeHorizontal * 0.5,
              left: navController.animatedPositionedLeftValue(),
              child: navController.currentIndex.value == 2
                  ? const SizedBox()
                  : Container(
                      height: AppSizes.blockSizeHorizontal * 0.8,
                      width: AppSizes.blockSizeHorizontal * 12,
                      decoration: BoxDecoration(
                        color: const Color(0xff86C5D8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
            ),

            /// FAB
            Positioned(
              top: -AppSizes.blockSizeHorizontal * 6,
              left: (AppSizes.screenWidth / 2) -
                  (AppSizes.blockSizeHorizontal * 7.2),
              child: Column(
                children: [
                  FloatingActionButton(
                    onPressed: navController.updateSelectedBar,
                    backgroundColor: AppColors.primaryColor,
                    shape: const CircleBorder(),
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  navController.currentIndex.value == 2
                      ? Container(
                          height: AppSizes.blockSizeHorizontal * 0.8,
                          width: AppSizes.blockSizeHorizontal * 12,
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        )
                      : const SizedBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget settingActionButtons(
      {required String? iconImage,
      required String? text,
      Callback? makeAction}) {
    return GestureDetector(
      onTap: makeAction,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset(
                  iconImage ?? "assets/profile/icons/edit.png",
                  height: 20.h,
                  width: 20.w,
                ),
                SizedBox(
                  width: 8.w,
                ),
                CustomText(
                  text: text ?? "Edit Profile",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff000000),
                ),
              ],
            ),
            Image.asset(
              "assets/icons/right_arrow.png",
              height: 25.h,
              width: 13.75.w,
            ),
          ],
        ),
      ),
    );
  }
}
