import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/auth/screens/forgot_pass.dart';
import 'package:stress_rant/feature/auth/screens/sign_up_screen.dart';
import '../../../../core/utils/image_path.dart';
import '../../../core/components/custom_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/components/custom_text_field.dart';
import '../../../core/utils/app_colors.dart';
import '../controller/sign_in_controller.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final controller = Get.find<SignInController>();

  @override
  Widget build(BuildContext context) {
    final signInKey = GlobalKey<FormState>();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
        ),
        child: Column(
          children: [
            SizedBox(
              height: 80.h,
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
                      key: signInKey,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 20.h,
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: CustomText(
                                text: "Welcome Back!",
                                fontSize: 23.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.black),
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: CustomText(
                              text: "Enter your credentials to Sign in",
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
                            // validator: validateEmail,
                            hintText: "email",
                            hintStyle: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w400,
                              fontSize: 15.sp,
                              color: Color(0xff000000).withValues(alpha: 0.60),
                            ),
                            focusNode: controller.emailFocusNode,
                            nextFocus: controller.passwordFocusNode,
                            prefixIcon: Icons.email,
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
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
                              cursorColor: AppColors.primaryColor,
                              // validator: validatePassword,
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
                            height: 50.h,
                          ),
                          // CustomButton(
                          //   text: "Sign in",
                          //   onTap: () async {
                          //     await controller.logIn(); // direct login call
                          //   },
                          //   borderRadius: 8.r,
                          // ),
                          Obx(
                            () => controller.isLoading.value
                                ? SpinKitSpinningLines(
                                    duration: Duration(seconds: 2),
                                    size: 60,
                                    color: AppColors.primaryColor,
                                  )
                                : CustomButton(
                                    text: "Sign in",
                                    onTap: () async {
                                      if (signInKey.currentState!.validate()) {
                                        await controller.logIn();
                                      }
                                    },
                                    borderRadius: 8.r,
                                  ),
                          ),
                          SizedBox(
                            height: 50.h,
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(SignUpScreen());
                            },
                            child: RichText(
                              text: TextSpan(
                                text: "Don’t have an account? ",
                                style: GoogleFonts.dmSans(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15.sp,
                                  color: Colors.black.withValues(alpha: 0.6),
                                ),
                                children: [
                                  TextSpan(
                                    text: "Sign up",
                                    style: GoogleFonts.dmSans(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.primaryColor,
                                        decoration: TextDecoration.underline),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          gapH12,
                          GestureDetector(
                            onTap: () {
                              Get.to(ForgotPass());
                            },
                            child: Text(
                              "Forgot Password?",
                              style: GoogleFonts.dmSans(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primaryColor,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.primaryColordark),
                            ),
                          ),
                          // Spacer(),
                          SizedBox(
                            height: 120.h,
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: CustomText(
                                text: "Version 1.0.0",
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor),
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
