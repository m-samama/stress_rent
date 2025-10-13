import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:stress_rant/feature/bottom_nav/screens/home_nav_screen.dart';
import '../../../../core/utils/image_path.dart';
import '../../../core/components/custom_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/utils/app_colors.dart';
import '../controller/otp_controller.dart';

class OtpScreen extends StatelessWidget {
  OtpScreen({super.key});

  final OtpController controller = Get.put(OtpController());

  @override
  Widget build(BuildContext context) {
    final signInKey = GlobalKey<FormState>();

    final defaultPinTheme = PinTheme(
      width: 60.w,
      height: 60.h,
      textStyle: TextStyle(
        fontSize: 22.sp,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.r),
        color: Colors.white,
      ),
    );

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
                          Align(
                            alignment: AlignmentDirectional.center,
                            child: CustomText(
                                text: "Confirm OTP Code:",
                                fontSize: 23.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.black),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          Align(
                            alignment: AlignmentDirectional.center,
                            child: CustomText(
                              text:
                                  "Enter the verification code sent to your phone number",
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.black.withValues(alpha: 0.6),
                            ),
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          //* Circular Pinput
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Pinput(
                              controller: controller.pinController,
                              length: 6,
                              defaultPinTheme: defaultPinTheme,
                              focusedPinTheme: defaultPinTheme.copyWith(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6.r),
                                  color: Colors.white,
                                  border: Border.all(
                                      color: AppColors.primaryColor, width: 2),
                                ),
                              ),
                              showCursor: true,
                              onCompleted: (pin) {
                                debugPrint("Entered OTP: $pin");
                              },
                            ),
                          ),
                          SizedBox(
                            height: 50.h,
                          ),

                          Obx(
                            () => controller.isLoading.value
                                ? SpinKitSpinningLines(
                                    duration: Duration(seconds: 2),
                                    size: 60,
                                    color: AppColors.primaryColor,
                                  )
                                : CustomButton(
                                    text: "Confirm",
                                    onTap: () {
                                      String enteredOtp =
                                          controller.pinController.text;

                                      // OTP validation
                                      if (enteredOtp.length == 6) {
                                        //* Route to home
                                        controller.verifyOTP();
                                        // Proceed if OTP is valid
                                      } else {
                                        Get.snackbar(
                                          'Invalid OTP',
                                          'Please enter a valid 6-digit OTP.',
                                          snackPosition: SnackPosition.BOTTOM,
                                          backgroundColor: Colors.red,
                                          colorText: Colors.white,
                                        ); // Show error if OTP is invalid
                                      }
                                    },
                                    borderRadius: 8.r,
                                  ),
                          ),

                          SizedBox(
                            height: 50.h,
                          ),

                          Obx(() {
                            return RichText(
                              text: TextSpan(
                                text: controller.isReset.value
                                    ? controller.didNotReceivedText.value
                                    : controller.resendText.value,
                                style: GoogleFonts.dmSans(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15.sp,
                                  color: Colors.black.withValues(alpha: 0.6),
                                ),
                                children: [
                                  TextSpan(
                                    text: controller.isReset.value
                                        ? controller.timerText.value
                                        : controller.timerText.value,
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        controller.isReset.value
                                            ? controller.resetTimer()
                                            : null;

                                        controller.resendOTP();
                                        debugPrint("You have pressed!");
                                      },
                                    style: GoogleFonts.dmSans(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w500,
                                        color: controller.isReset.value
                                            ? AppColors.primaryColor
                                            : Colors.black
                                                .withValues(alpha: 0.6),
                                        decoration: controller.isReset.value
                                            ? TextDecoration.underline
                                            : TextDecoration.none),
                                  ),
                                ],
                              ),
                            );
                          }),

                          SizedBox(
                            height: 180.h,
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
