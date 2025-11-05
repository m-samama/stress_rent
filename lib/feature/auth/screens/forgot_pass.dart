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
import 'package:stress_rant/feature/auth/screens/otp_screen_forgotpass.dart';

import '../../../../core/utils/image_path.dart';
import '../../../core/components/custom_button.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/components/custom_text_field.dart';
import '../../../core/utils/app_colors.dart';
import '../controller/sign_in_controller.dart';

class ForgotPass extends StatelessWidget {
  ForgotPass({super.key});

  final controller = Get.put(ForgotPasswordController());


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
                                text: "Reset your Password",
                                fontSize: 23.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.black),
                          ),
                          gapH20,
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: CustomText(
                              text:
                                  "Enter the your email and we will send you OTP and to rest you password.",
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
                            // nextFocus: controller.,
                            prefixIcon: Icons.email,
                          ),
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
                                       await controller.sendResetCode();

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

class ForgotPasswordResponse {
  final int? status;
  final String? message;
  final dynamic? data;

  ForgotPasswordResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory ForgotPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ForgotPasswordResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "data": data,
    };
  }
}


class ForgotPasswordController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();

  final Logger logger = Logger();
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  RxBool isLoading = false.obs;
  Rx<ForgotPasswordResponse?> forgotPasswordResponse =
      Rx<ForgotPasswordResponse?>(null);

  /// Send OTP to Email
  Future<void> sendResetCode() async {
    await preferencesHelper.init();

    Map<String, dynamic> body = {
      "email": emailController.text.trim(),
    };

    debugPrint("📤 Sending Forgot Password Payload: $body");

    try {
      isLoading.value = true;
      String url = Utils.baseUrl + Utils.forgotPassword;

      final response = await NetworkCaller().postRequest(url, body: body);

      if (response.isSuccess) {
        final data = ForgotPasswordResponse.fromJson(response.responseData);
        forgotPasswordResponse.value = data;

        // Save email in preferences for later use
        await preferencesHelper.setString("userEmail", body["email"]);

        Get.snackbar("Success", data.message!,
            backgroundColor: Colors.green, colorText: Colors.white);

        // Navigate to OTP screen
        Get.to(() => OtpScreenForgotpass());

        debugPrint("✅ Forgot Password Success: ${data.message}");
      } else {
        Get.snackbar("Error",
            response.responseData['message'] ?? "Something went wrong!",
            backgroundColor: Colors.red, colorText: Colors.white);

        debugPrint("❌ Forgot Password Failed: ${response.responseData}");
      }
    } catch (e) {
      debugPrint("❌ Exception in ForgotPasswordController: $e");
      Get.snackbar("Error", "Something went wrong. Please try again.",
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
