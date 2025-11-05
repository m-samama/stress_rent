import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/auth/controller/sign_up_controller.dart';
import 'package:stress_rant/feature/auth/model/register_modal.dart';
import 'package:stress_rant/feature/auth/screens/reset_pass.dart';
import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';
import '../../bottom_nav/screens/home_nav_screen.dart';
import '../../profile/controller/fetch_profile_controller.dart';
import '../../profile/controller/profile_bar_controller.dart';

class VerifyOtpResponse2 {
  final int status;
  final String message;
  final String? resetToken;

  VerifyOtpResponse2({
    required this.status,
    required this.message,
    this.resetToken,
  });

  factory VerifyOtpResponse2.fromJson(Map<String, dynamic> json) {
    return VerifyOtpResponse2(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      resetToken: json['reset_token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "reset_token": resetToken,
    };
  }
}

class OtpforgotpassController extends GetxController {
  RxString timerText = "59s".obs;
  RxBool isReset = false.obs;
  int countdown = 59;
  late Timer _timer;

  RxBool isLoading = false.obs;
  final Logger logger = Logger();
  final isReSendValueLoading = false.obs;
  final TextEditingController pinController = TextEditingController();
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  var didNotReceivedText = "Did not receive code? ".obs;
  var resendText = "Resend code in ".obs;

  /// Timer Logic
  void startTimer() {
    isReset.value = false;
    countdown = 59;
    timerText.value = "59s";

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown > 0) {
        countdown--;
        timerText.value = "${countdown}s";
      } else {
        timer.cancel();
        isReset.value = true;
        timerText.value = "Resend";
      }
    });
  }

  /// Verify OTP and navigate to reset password
Future<void> verifyOTP() async {
  await preferencesHelper.init();
  final email = await preferencesHelper.getString("userEmail");
  final otp = pinController.text.trim();

  if (email == null || email.isEmpty) {
    Get.snackbar("Error", "Email not found!",
        backgroundColor: Colors.red, colorText: Colors.white);
    return;
  }

  final body = {
    "email": email,
    "otp": otp, // ✅ correct according to your backend
  };

  try {
    isLoading.value = true;
    String url = Utils.baseUrl + Utils.verifyResetOtp;

    debugPrint("📩 Sending Verify OTP Body: $body");
    final response = await NetworkCaller().postRequest(url, body: body);
    debugPrint("📥 Verify OTP Response: ${response.responseData}");

    if (response.isSuccess) {
      // ✅ Get reset token from nested data
      final resetToken = response.responseData['data']?['reset_token'];
      if (resetToken == null || resetToken.isEmpty) {
        Get.snackbar("Error", "Reset token not found in response!",
            backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }

      // ✅ Save to preferences
      await preferencesHelper.setString("resetToken", resetToken);
      debugPrint("✅ Reset token saved in prefs: $resetToken");

      Get.snackbar("Success", "OTP verified successfully",
          backgroundColor: Colors.green, colorText: Colors.white);

      // ✅ Go to reset password screen
      Get.to(() => ResetPass());
    } else {
      Get.snackbar("Error",
          response.responseData['message'] ?? "Invalid or expired OTP",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  } catch (e, s) {
    logger.e("❌ verifyOTP Error", error: e, stackTrace: s);
    Get.snackbar("Error", "Something went wrong!",
        backgroundColor: Colors.red, colorText: Colors.white);
  } finally {
    isLoading.value = false;
  }
}

  /// Resend OTP
  Future<void> resendOTP() async {
    await preferencesHelper.init();
    final email = await preferencesHelper.getString("userEmail");

    if (email == null || email.isEmpty) {
      Get.snackbar("Error", "Email not found to resend OTP!",
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    Map<String, dynamic> body = {"email": email};

    try {
      isReSendValueLoading.value = true;
      String url = Utils.baseUrl + Utils.forgotPassword;

      final response = await NetworkCaller().postRequest(url, body: body);

      if (response.isSuccess) {
        Get.snackbar("Code Sent", "OTP has been resent to your email!",
            backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", response.responseData['message'] ?? "Failed",
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      debugPrint("❌ Error in resendOTP: $e");
    } finally {
      isReSendValueLoading.value = false;
      resetTimer();
    }
  }

  void resetTimer() {
    _timer.cancel();
    startTimer();
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }
}

////////////////////////////////////////////////////////////////
class OtpController extends GetxController {
  RxString timerText = "59s".obs;
  RxBool isReset = false.obs;
  int countdown = 59;
  late Timer _timer;

  var didNotReceivedText = "Did not receive code? ".obs;
  var resendText = "Resend code in ".obs;
  final barController = Get.put(BarController());
  final fetchProfile = Get.put(FetchProfileController());

  RxBool isLoading = false.obs;
  final Logger logger = Logger();
  final isReSendValueLoading = false.obs;
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final TextEditingController pinController = TextEditingController();
  final SignUpController signUpController = Get.put(SignUpController());

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  void startTimer() {
    isReset.value = false;
    countdown = 59;
    timerText.value = "59s";

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (countdown > 0) {
        countdown--;
        timerText.value = "${countdown}s";
      } else {
        timer.cancel();
        isReset.value = true;
        timerText.value = "Reset";
      }
    });
  }

  Future<void> verifyOTP() async {
    final email = await preferencesHelper.getString("userEmail");
    final otp = pinController.text.trim();

    if (email == null || email.isEmpty) {
      Get.snackbar("Error", "Email not found!",
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    final body = {"email": email, "otp": otp};

    try {
      isLoading.value = true;
      String url = Utils.baseUrl + Utils.verifyOTP;

      final response = await NetworkCaller().postRequest(url, body: body);
      logger.i("Verify OTP Response: ${response.responseData}");

      if (response.isSuccess) {
        final verifyResponse =
            VerifyOtpResponse.fromJson(response.responseData);

        //  Save token
        await preferencesHelper.setString("userToken", verifyResponse.token);

        //  Fetch Profile Immediately After OTP Success
        if (Get.isRegistered<FetchProfileController>()) {
          final profileController = Get.find<FetchProfileController>();
          await profileController
              .fetchProfileDetails(); // refresh profile immediately
        } else {
          final profileController = Get.put(FetchProfileController());
          await profileController.fetchProfileDetails();
        }

        //  Success Message
        Get.snackbar(
          "Success",
          verifyResponse.message,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        //  Navigate to Home
        Get.offAll(HomeNavScreen());
      } else {
        Get.snackbar("Error", response.responseData['message'] ?? "Invalid OTP",
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e, s) {
      logger.e(" verifyOTP Error", error: e, stackTrace: s);
      Get.snackbar("Error", "Something went wrong!",
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  /// Resend OTP
  Future<void> resendOTP() async {
    String email = signUpController.emailController.text.trim();

    Map<String, dynamic> body = {
      "email": email,
    };

    try {
      isReSendValueLoading.value = true;
      String url = Utils.baseUrl + Utils.sendOtp;

      final response = await NetworkCaller().postRequest(url, body: body);

      if (response.isSuccess) {
        final sendResponse = SendOtpResponse.fromJson(response.responseData);

        logger.i("📩 OTP sent: ${sendResponse.otp}");
        Get.snackbar("Code Sent", "OTP has been sent to your email!",
            backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", response.responseData['message'] ?? "Failed",
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      debugPrint("❌ Error: $e");
    } finally {
      isReSendValueLoading.value = false;
    }
  }

  void resetTimer() {
    _timer.cancel();
    startTimer();
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }
}
