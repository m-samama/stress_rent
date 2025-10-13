import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import '../../../../../core/components/custom_text.dart';
import '../../../core/components/custom_button.dart';
import '../../../core/components/custom_text_field_with_suffix.dart';
import '../../../core/utils/app_colors.dart';
import '../controller/change_profile_controller.dart';

class AccountDetails extends StatefulWidget {
  AccountDetails({super.key});

  @override
  State<AccountDetails> createState() => _AccountDetailsState();
}

class _AccountDetailsState extends State<AccountDetails> {
  bool isEnabled = true;
  final screenController = Get.find<ChangeProfileController>();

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
            SizedBox(height: 24.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      // screenController.updateIndex(2);
                    },
                    child: Icon(Icons.arrow_back_ios_sharp),
                  ),
                  SizedBox(
                    width: width / 4.8,
                  ),
                  CustomText(
                    text: "Account Details",
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff000000),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 32.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              margin: EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Column(
                children: [
                  //* Gmail
                  CustomTextFieldWithSuffix(
                    hintText: "user@gmail.com",
                    prefixIcon: Icons.mail,
                    borderSide: BorderSide(
                      color: Color(0xff000000).withOpacity(0.20),
                    ),
                    fillColor: Colors.transparent,
                    suffix: IntrinsicWidth(
                      // Constrains width to the content inside
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: CustomText(
                            text: "Change",
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    textStyle: GoogleFonts.dmSans(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    hintStyle: GoogleFonts.dmSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff000000),
                    ),
                  ),

                  SizedBox(
                    height: 8.h,
                  ),

                  //* Password
                  CustomTextFieldWithSuffix(
                    hintText: "*********",
                    prefixIcon: Icons.lock,
                    borderSide: BorderSide(
                      color: Color(0xff000000).withOpacity(0.20),
                    ),
                    fillColor: Colors.transparent,
                    suffix: IntrinsicWidth(
                      // Constrains width to the content inside
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: CustomText(
                            text: "Change",
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    textStyle: GoogleFonts.dmSans(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    hintStyle: GoogleFonts.dmSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff000000),
                    ),
                  ),
                  SizedBox(
                    height: 8.h,
                  ),

                  //* Multi Factor Auth
                  CustomTextFieldWithSuffix(
                    isReadOnlyTrue: true,
                    hintText: "Enable Multi-Factor Authentication",
                    hintStyle: GoogleFonts.dmSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColor),
                    prefixIcon: Icons.privacy_tip,
                    borderSide: BorderSide(
                      color: Color(0xff000000).withOpacity(0.20),
                    ),
                    fillColor: Colors.transparent,
                    suffix: IntrinsicWidth(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isEnabled = !isEnabled;
                                });
                              },
                              child: CustomText(
                                text: isEnabled ? "Enable" : "Disable",
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor,
                              ),
                            )
                            //  CustomText(
                            //   text: "Enable",
                            //   fontSize: 15.sp,
                            //   fontWeight: FontWeight.w500,
                            //   color: AppColors.primaryColor,
                            // ),
                            ),
                      ),
                    ),
                    textStyle: GoogleFonts.dmSans(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(
                    height: 24.h,
                  ),
                  CustomButton(
                    text: "Save",
                    borderRadius: 6.r,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
