import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/auth/controller/sign_up_controller.dart';
import 'package:stress_rant/feature/auth/controller/stressor_icon_controller.dart';
import 'package:stress_rant/feature/auth/screens/sign_in_screen.dart';
import 'package:stress_rant/feature/auth/screens/sign_up_screen.dart';
import '../../../../core/utils/image_path.dart';
import '../../../core/components/custom_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/components/custom_text_field.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/validation/email_validation.dart';
import '../controller/sign_in_controller.dart';

class SignUpEmailScreen extends StatelessWidget {
  SignUpEmailScreen({super.key});

  final SignInController controller = Get.put(SignInController());
  final SignUpController signUpController = Get.put(SignUpController());
  final StressorIconController iconController =
      Get.put(StressorIconController());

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
                                text: "Sign up",
                                fontSize: 23.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.black),
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: CustomText(
                              text:
                                  "Welcome to Phictly. Enter your email to start \nyour next read. or watch.",
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.black.withValues(alpha: 0.6),
                            ),
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          CustomTextField(
                            controller: signUpController.emailController,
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
                            height: 24,
                          ),
                          RichText(
                            text: TextSpan(
                              text: "By signing up you agree to Phictly's ",
                              style: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w400,
                                fontSize: 15.sp,
                                color: Colors.black.withValues(alpha: 0.6),
                              ),
                              children: [
                                TextSpan(
                                  text: "Terms of Service",
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      debugPrint(
                                          "++++++++++++++++++++You have tapped on Terms of Service");
                                    },
                                  style: GoogleFonts.dmSans(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.primaryColor,
                                      decoration: TextDecoration.underline),
                                ),
                                TextSpan(
                                    text: " and ",
                                    style: GoogleFonts.dmSans(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15.sp,
                                      color:
                                          Colors.black.withValues(alpha: 0.6),
                                    )),
                                TextSpan(
                                  text: "Privacy Policy",
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      debugPrint(
                                          "++++++++++++++++++++You have tapped on Privacy Policy");
                                    },
                                  style: GoogleFonts.dmSans(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.primaryColor,
                                      decoration: TextDecoration.underline),
                                ),
                                TextSpan(
                                    text:
                                        ". You agree that your contact information will be shared with our partners for marketing purposes",
                                    style: GoogleFonts.dmSans(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15.sp,
                                      color:
                                          Colors.black.withValues(alpha: 0.6),
                                    )),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          // Obx(
                          //   () => iconController.isIconAvailable.value
                          //       ? SpinKitSpinningLines(
                          //           duration: Duration(seconds: 2),
                          //           size: 60,
                          //           color: AppColors.primaryColor,
                          //         )
                          //       : CustomButton(
                          //           text: "Continue",
                          //           onTap: () async {
                          //             if (signInKey.currentState!.validate()) {
                          //               await iconController
                          //                   .fetchStressorIcons();
                          //               Get.offAll(SignUpScreen());
                          //             }
                          //           },
                          //           borderRadius: 8.r,
                          //         ),
                          // ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: Colors.black.withValues(alpha: 0.6),
                                ),
                              ),
                              SizedBox(
                                width: 4.w,
                              ),
                              CustomText(
                                text: "Or",
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.black.withValues(alpha: 0.6),
                              ),
                              SizedBox(
                                width: 4.w,
                              ),
                              Expanded(
                                child: Divider(
                                  color: Colors.black.withValues(alpha: 0.6),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/google.png",
                                  height: 40.h,
                                  width: 40.h,
                                ),
                                SizedBox(
                                  width: 30.h,
                                ),
                                Image.asset(
                                  "assets/image/apple.png",
                                  height: 45.h,
                                  width: 45.h,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(SignInScreen());
                            },
                            child: RichText(
                              text: TextSpan(
                                text: "Already have an account? ",
                                style: GoogleFonts.dmSans(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15.sp,
                                  color: Colors.black.withValues(alpha: 0.6),
                                ),
                                children: [
                                  TextSpan(
                                    text: "Log in",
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
                          SizedBox(
                            height: 35.h,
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
