import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/utils/app_colors.dart';
import '../controller/change_profile_controller.dart';

class AboutScreen extends StatelessWidget {
  AboutScreen({super.key});

  final controller = Get.find<ChangeProfileController>();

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
                      Navigator.pop(context);
                      // controller.updateIndex(2);
                    },
                    child: Icon(Icons.arrow_back_ios_sharp),
                  ),
                  SizedBox(
                    width: width / 3.2,
                  ),
                  CustomText(
                    text: "About",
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
              color: Colors.grey.withValues(alpha: 0.60),
            ),
            settingActionButtons(
                iconImage: "assets/icons/visitor_agreement.png",
                text: "Visitor Agreement"),
            Divider(
              color: Colors.grey.withValues(alpha: 0.60),
            ),
            settingActionButtons(
                makeAction: () {
                  // controller.updateIndex(5);
                },
                iconImage: "assets/icons/privacy_policy.png",
                text: "Privacy Policy"),
            Divider(
              color: Colors.grey.withValues(alpha: 0.60),
            ),
            settingActionButtons(
                makeAction: () {
                  //* Your actions
                  //controller.updateIndex(12);
                },
                iconImage: "assets/icons/about_us.png",
                text: "About Us"),
            Divider(
              color: Colors.grey.withValues(alpha: 0.60),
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
