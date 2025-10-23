import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/validation/email_validation.dart';
import 'package:stress_rant/feature/auth/controller/stressor_icon_controller.dart';
import 'package:stress_rant/feature/auth/screens/sign_in_screen.dart';
import '../../../../core/utils/image_path.dart';
import '../../../../core/validation/password_validation.dart';
import '../../../core/components/custom_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/components/custom_text_field.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/validation/date_validation.dart';
import '../../../core/validation/name_validator.dart';
import '../../../core/validation/phone_validation.dart';
import '../../profile/controller/change_profile_controller.dart';
import '../controller/date_controller.dart';
import '../controller/sign_up_controller.dart';
import '../widgets/dropdown_stressor_icon.dart';
import '../widgets/dropdown_location.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final controller = Get.find<SignUpController>();

  final dateController = Get.find<DateController>();

  final profileController = Get.find<ChangeProfileController>();

  final List<String> genderList = ["Male", "Female"];

  final iconController = Get.find<StressorIconController>();

  final List<String> locationList = [
    "United States",
    "Canada",
    "Jamaica",
    "Dominican Republic",
    "Mexico",
    "Brazil",
    "Argentina",
    "Chile",
    "Colombia",
    "Peru",
    "Bolivia",
    "United Kingdom",
    "Germany",
    "France",
    "Spain",
    "Italy",
    "Netherlands",
    "Sweden",
    "Poland",
    "China",
    "India",
    "Japan",
    "South Korea",
    "Indonesia",
    "Thailand",
    "Philippines",
    "Australia",
    "New Zealand",
    "South Africa",
    "Nigeria",
    "Kenya",
    "Egypt",
    "United Arab Emirates",
    "Saudi Arabia",
    "Turkey"
  ];

  @override
  Widget build(BuildContext context) {
    final signUpKey = GlobalKey<FormState>();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
        ),
        child: Column(
          children: [
            SafeArea(
              child: GestureDetector(
                onTap: () {
                  Get.to(SignInScreen());
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 16.0, top: 16),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Icon(
                      Icons.arrow_back_ios_rounded,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional.center,
              child: Image.asset(Images.splashScreen,
                  fit: BoxFit.cover, width: 343.w, height: 240.h),
            ),
            Expanded(
              child: Container(
                // width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Color(0xffEEF0F8),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(25.r),
                    topLeft: Radius.circular(25.r),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Form(
                      key: signUpKey,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 20.h,
                          ),

                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: CustomText(
                                text: "Sign Up",
                                fontSize: 23.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.black),
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: CustomText(
                              text: "Please fill the fields below",
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.black.withValues(alpha: 0.6),
                            ),
                          ),
                          SizedBox(
                            height: 24,
                          ),

                          CustomTextField(
                            controller: controller.emailController,
                            validator: validateEmail,
                            hintText: "email",
                            hintStyle: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w400,
                              fontSize: 15.sp,
                              color: Color(0xff000000).withValues(alpha: 0.60),
                            ),
                            prefixIcon: Icons.email,
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          //* Username
                          CustomTextField(
                            controller: controller.usernameController,
                            validator: validateName,
                            hintText: "username",
                            hintStyle: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w400,
                              fontSize: 15.sp,
                              color: Color(0xff000000).withValues(alpha: 0.60),
                            ),
                            prefixIcon: Icons.person,
                          ),

                          SizedBox(
                            height: 16.h,
                          ),

                          //* Password
                          Obx(() {
                            return CustomTextField(
                              controller: controller.passwordController,
                              hintText: "password",
                              hintStyle: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w400,
                                fontSize: 15.sp,
                                color:
                                    Color(0xff000000).withValues(alpha: 0.60),
                              ),
                              validator: validatePassword,
                              prefixIcon: Icons.lock,
                              suffixIcon: controller.isEyeOpen.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              suffixIconAction: controller.updateEye,
                              isObscure: !controller
                                  .isEyeOpen.value, // FIXED: Toggle correctly
                            );
                          }),

                          SizedBox(
                            height: 16.h,
                          ),

                          //*
                          CustomTextField(
                            controller: controller.phoneController,
                            validator: phoneValidation,
                            hintText: "phone",
                            hintStyle: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w400,
                              fontSize: 15.sp,
                              color: Color(0xff000000).withValues(alpha: 0.60),
                            ),
                            inputType: TextInputType.number,
                            prefixIcon: Icons.phone,
                          ),

                          SizedBox(
                            height: 16.h,
                          ),

                          CustomTextField(
                            controller: controller.ageController,
                            validator: dateValidation,
                            hintText: "age",
                            prefixIcon: Icons.calendar_month,
                            hintStyle: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w400,
                              fontSize: 15.sp,
                              color: Color(0xff000000).withValues(alpha: 0.60),
                            ),
                            inputType: TextInputType.datetime,
                          ),

                          SizedBox(
                            height: 16.h,
                          ),

                          DropdownLocation(
                            locationList: locationList,
                            selectedHint: "location",
                            icon: Icons.location_on,
                          ),

                          SizedBox(
                            height: 16.h,
                          ),

                          DropdownStressorIcon(
                            genderList: [
                              "assets/image/shape.png", // Classic
                              "assets/image/profile_sticker.png", // Cat
                              "assets/image/post_image_3.png", // Dog
                            ],
                            selectedHint:
                                "Select your preferred status icon style",
                            icon: Icons.mood,
                          ),

                          // DropdownStressorIcon(
                          //   genderList: iconController.stressorIconList,
                          //   selectedHint:
                          //       "Select your preferred status icon style",
                          //   icon: Icons.mood,
                          // ),

                          SizedBox(
                            height: 40.h,
                          ),

                          Obx(
                            () => controller.isLoading.value
                                ? SpinKitSpinningLines(
                                    duration: Duration(seconds: 2),
                                    size: 60,
                                    color: AppColors.primaryColor,
                                  )
                                : CustomButton(
                                    text: "Sign up",
                                    onTap: () async {
                                      if (signUpKey.currentState!.validate()) {
                                        profileController.currentIndex.value =
                                            0;
                                        await controller.signUp(context);
                                      }
                                      //* Just implement route
                                    },
                                    borderRadius: 8.r,
                                  ),
                          ),

                          SizedBox(
                            height: 45.h,
                          ),

                          Align(
                            alignment: Alignment.bottomCenter,
                            child: CustomText(
                                text: "Version 1.0.0",
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor),
                          ),

                          SizedBox(
                            height: 10.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
