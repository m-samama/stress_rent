import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:stress_rant/feature/post/controller/post_controller.dart';

import '../../../core/components/custom_text_form_field_without_icon.dart';
import '../../../core/helper/responsive_helper.dart';
import '../../bottom_nav/controller/bottom_nav_controller.dart';
import '../../explore/controller/fetch_category_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/components/custom_text.dart';
import '../../../core/components/custom_button.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/app_colors.dart';
import '../../home/controller/fetch_post_controller.dart';
import '../widgets/chapter_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PostScreen extends StatelessWidget {
  PostScreen({super.key});

  final postController = Get.put(PostController());
  final fetchCategory = Get.put(FetchCategoryController());
  final navController = Get.find<BottomNavController>();
  final fetchPosts = Get.put(FetchPostController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

    return Scaffold(
      backgroundColor: Color(0xffF0F9FF),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //* App Bar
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
                        bottom: 20.0, left: 16, right: 28),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          "assets/image/stress_rant_home.png",
                          width: 136.w,
                          height: responsiveHelper.responsiveHeight(),
                          fit: BoxFit.cover,
                        ),
                        SizedBox(),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 16.h,
            ),

            //* Create Club
            Padding(
              padding: const EdgeInsets.only(left: 16.0, bottom: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      //* Your actions
                    },
                    child: Icon(Icons.arrow_back_ios_sharp),
                  ),
                  SizedBox(
                    width: width / 4,
                  ),
                  CustomText(
                    text: "StressRant",
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff000000),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 16.h,
            ),

            //* Create Post Container
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: 8,
              ),
              width: width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6.0.r),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 14.0, top: 14, bottom: 14, right: 14),
                child: Column(
                  children: [
                    CustomTextFormFieldWithoutIcon(
                      controller: postController.title,
                      borderColor: Color(0xff000000).withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(10.r),
                      hintText: "What's on your mind?",
                      textStyle: GoogleFonts.dmSans(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff000000).withValues(alpha: 0.60),
                      ),
                      cursorColor: Colors.black.withValues(alpha: 0.60),
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    CustomTextFormFieldWithoutIcon(
                      controller: postController.description,
                      maxLines: 5,
                      borderColor: Color(0xff000000).withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(10.r),
                      hintText: "Long description...",
                      textStyle: GoogleFonts.dmSans(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff000000).withValues(alpha: 0.60),
                      ),
                      cursorColor: Colors.black.withValues(alpha: 0.60),
                    ),
                    SizedBox(
                      height: 32.h,
                    ),
                    CustomText(
                      text: "Stressor",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff000000),
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    ChapterDropdown(),
                    SizedBox(
                      height: 100.h,
                    ),
                    Obx(() {
                      return postController.isLoading.value
                          ? SpinKitSpinningLines(
                              duration: Duration(seconds: 2),
                              size: 60,
                              color: AppColors.primaryColor,
                            )
                          : CustomButton(
                              onTap: () async {
                                await postController.postStressContent();
                                navController.updateIndex(0);
                                navController.currentIndex.value = 0;
                                fetchPosts.fetchProfileDetails();
                              },
                              text: "Post");
                    }),
                    SizedBox(
                      height: 8.h,
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
