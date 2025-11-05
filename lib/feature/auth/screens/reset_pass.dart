import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/auth/screens/sign_in_screen.dart';

import '../../../../core/utils/image_path.dart';
import '../../../core/components/custom_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/components/custom_text_field.dart';
import '../../../core/utils/app_colors.dart';



class ResetPass extends StatelessWidget {
  ResetPass({super.key});

  final controller = Get.put(ResetPasswordController());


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
                            height: 40.h,
                          ),
                          Align(
                            alignment: AlignmentDirectional.center,
                            child: CustomText(
                                text: "Change Password",
                                fontSize: 23.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.black),
                          ),
                          gapH20,
                          Obx(() {
                            return CustomTextField(
                              controller: controller.newPasswordController,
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
                              suffixIconAction: controller.update,
                              isObscure: !controller
                                  .isEyeOpen.value, // FIXED: Toggle correctly
                            );
                          }),
                          gapH24,
                          Obx(() {
                            return CustomTextField(
                              controller: controller.confirmPasswordController,
                              hintText: "Confrom password",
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
                              suffixIconAction: controller.update,
                              isObscure: !controller
                                  .isEyeOpen.value, // FIXED: Toggle correctly
                            );
                          }),
                          SizedBox(
                            height: 16.h,
                          ),
                          Obx(
                            () => controller.isLoading.value
                                ? SpinKitSpinningLines(
                                    duration: Duration(seconds: 2),
                                    size: 60,
                                    color: AppColors.primaryColor,
                                  )
                                : CustomButton(
                                    text: "Submit",
                                    onTap: () async {
                                      if (signInKey.currentState!.validate()) {
                                       await controller.resetPassword();
                                      }
                                    },
                                    borderRadius: 8.r,
                                  ),
                          ),
                          SizedBox(
                            height: 50.h,
                          ),
                          SizedBox(
                            height: 150.h,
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


class ResetPasswordResponse {
  final int status;
  final String message;

  ResetPasswordResponse({
    required this.status,
    required this.message,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ResetPasswordResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
    };
  }
}

/////////////////////////


class ResetPasswordController extends GetxController {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final Logger logger = Logger();
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  RxBool isLoading = false.obs;
  RxBool isEyeOpen = false.obs;
  Rx<ResetPasswordResponse?> resetPasswordResponse = Rx<ResetPasswordResponse?>(null);

  void toggleEye() {
    isEyeOpen.value = !isEyeOpen.value;
  }

  /// Reset Password API Call
  Future<void> resetPassword() async {
    await preferencesHelper.init();

    final email = await preferencesHelper.getString("userEmail");
    final resetToken = await preferencesHelper.getString("resetToken");
    final newPassword = newPasswordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (email == null || email.isEmpty) {
      Get.snackbar("Error", "Email not found!",
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (resetToken == null || resetToken.isEmpty) {
      Get.snackbar("Error", "Reset token missing!",
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (newPassword.isEmpty || confirmPassword.isEmpty) {
      Get.snackbar("Error", "Please fill both password fields",
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    if (newPassword != confirmPassword) {
      Get.snackbar("Error", "Passwords do not match!",
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    Map<String, dynamic> body = {
      "email": email,
      "reset_token": resetToken,
      "new_password": newPassword,
    };

    debugPrint("📤 Reset Password Payload: $body");

    try {
      isLoading.value = true;

      String url = Utils.baseUrl + Utils.resetPassword;
      final response = await NetworkCaller().postRequest(url, body: body);

      if (response.isSuccess) {
        final data = ResetPasswordResponse.fromJson(response.responseData);
        resetPasswordResponse.value = data;

        Get.snackbar("Success", data.message,
            backgroundColor: Colors.green, colorText: Colors.white);

        // Clear all controllers & prefs
        newPasswordController.clear();
        confirmPasswordController.clear();
        await preferencesHelper.remove("resetToken");

        // Navigate to login screen
        Get.offAll(() => SignInScreen());

        debugPrint("✅ Password reset successfully");
      } else {
        Get.snackbar("Error",
            response.responseData['message'] ?? "Something went wrong!",
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e, s) {
      logger.e("❌ resetPassword Error", error: e, stackTrace: s);
      Get.snackbar("Error", "Something went wrong!",
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
