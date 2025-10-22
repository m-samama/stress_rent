// import 'dart:async';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:logger/logger.dart';
// import 'package:stress_rant/feature/auth/controller/sign_up_controller.dart';

// import '../../../core/helper/sheared_prefarences_helper.dart';
// import '../../../core/network_caller/service/service.dart';
// import '../../../core/network_caller/utils/utils.dart';
// import '../../bottom_nav/screens/home_nav_screen.dart';
// import '../../profile/controller/fetch_profile_controller.dart';
// import '../../profile/controller/profile_bar_controller.dart';

// class OtpController extends GetxController {
//   RxString timerText = "32s".obs;
//   RxBool isReset = false.obs;
//   int countdown = 32;
//   late Timer _timer;

//   var didNotReceivedText = "Did not receive code? ".obs;
//   var resendText = "Resend code in ".obs;
//   final barController = Get.put(BarController());
//   final fetchProfile = Get.put(FetchProfileController());

//   @override
//   void onInit() {
//     startTimer();
//     super.onInit();
//   }

//   void startTimer() {
//     isReset.value = false;
//     countdown = 32;
//     timerText.value = "32s";

//     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       if (countdown > 0) {
//         countdown--;
//         timerText.value = "${countdown}s";
//       } else {
//         timer.cancel();
//         isReset.value = true;
//         timerText.value = "Reset";
//       }
//     });
//   }

//   RxBool isLoading = false.obs;
//   final Logger logger = Logger();
//   final isReSendValueLoading = false.obs;
//   SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final TextEditingController pinController = TextEditingController();
//   final SignUpController signUpController = Get.put(SignUpController());

//   Future<void> verifyOTP() async {
//     String? token = preferencesHelper.getString("userToken");

//     Map<String, dynamic> registration = {
//       "otp": pinController.text.trim(),
//     };

//     try {
//       isLoading.value = true;
//       String url = Utils.baseUrl + Utils.verifyOTP;
//       final response = await NetworkCaller().postRequest(
//         url,
//         body: registration,
//         token: token
//       );
//       if (response.isSuccess) {
//         pinController.clear();

//         await fetchProfile.fetchProfileDetails();
//         barController.selectedIcon();
//         //* Implement route
//         Get.offAll(HomeNavScreen());

//       }else if(response.statusCode == 409){
//         Get.snackbar("Email Exist", "This email already been used", backgroundColor: Color(0xffF44336));
//       }
//     } catch (e) {
//       debugPrint("Error: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> resendOTP() async {
//     String? token = preferencesHelper.getString("userToken");
//     debugPrint("++++++++++++++++++++++++++++++++++++++++++++++++${signUpController.phoneController.text}");

//     Map<String, dynamic> resendOTP = {
//       "phoneNumber": signUpController.phoneController.value,
//     };

//     try {
//       isReSendValueLoading.value = true;
//       String url = Utils.baseUrl + Utils.sendOtp;

//       final response = await NetworkCaller().postRequest(
//           url,
//           body: resendOTP,
//           token: token
//       );

//       if (response.isSuccess) {
//         await preferencesHelper.setString("userToken", response.responseData['token']);

//         logger.i(response.responseData);
//         Get.snackbar("Code Send", "OTP has been send!", backgroundColor: Colors.green);

//       }else if(response.statusCode == 409){
//         Get.snackbar("Email Exist", "This email already been used", backgroundColor: Color(0xffF44336));
//       }
//     } catch (e) {
//       debugPrint("Error: $e");
//     } finally {
//       isReSendValueLoading.value = false;
//     }
//   }

//   void resetTimer() {
//     _timer.cancel();
//     startTimer();
//   }

//   @override
//   void onClose() {
//     _timer.cancel();
//     super.onClose();
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/auth/controller/sign_up_controller.dart';
import 'package:stress_rant/feature/auth/model/register_modal.dart';
import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';
import '../../bottom_nav/screens/home_nav_screen.dart';
import '../../profile/controller/fetch_profile_controller.dart';
import '../../profile/controller/profile_bar_controller.dart';

class OtpController extends GetxController {
  RxString timerText = "32s".obs;
  RxBool isReset = false.obs;
  int countdown = 32;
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
    countdown = 32;
    timerText.value = "32s";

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
      logger.i("📨 Verify OTP Response: ${response.responseData}");

      if (response.isSuccess) {
        final verifyResponse =
            VerifyOtpResponse.fromJson(response.responseData);

        // ✅ Save token
        await preferencesHelper.setString("userToken", verifyResponse.token);

        // ✅ 👇 Fetch Profile Immediately After OTP Success
        if (Get.isRegistered<FetchProfileController>()) {
          final profileController = Get.find<FetchProfileController>();
          await profileController
              .fetchProfileDetails(); // refresh profile immediately
        } else {
          final profileController = Get.put(FetchProfileController());
          await profileController.fetchProfileDetails();
        }

        // ✅ Success Message
        Get.snackbar(
          "Success",
          verifyResponse.message,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // ✅ Navigate to Home
        Get.offAll(HomeNavScreen());
      } else {
        Get.snackbar("Error", response.responseData['message'] ?? "Invalid OTP",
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

// Future<void> verifyOTP() async {
//   final email = await preferencesHelper.getString("userEmail");
//   final otp = pinController.text.trim();

//   if (email == null || email.isEmpty) {
//     Get.snackbar("Error", "Email not found!",
//         backgroundColor: Colors.red, colorText: Colors.white);
//     return;
//   }

//   final body = {"email": email, "otp": otp};

//   try {
//     isLoading.value = true;
//     String url = Utils.baseUrl + Utils.verifyOTP;

//     final response = await NetworkCaller().postRequest(url, body: body);
//     logger.i("📨 Verify OTP Response: ${response.responseData}");

//     if (response.isSuccess) {
//       final verifyResponse = VerifyOtpResponse.fromJson(response.responseData);
//       await preferencesHelper.setString("userToken", verifyResponse.token);

//       Get.snackbar("Success", verifyResponse.message,
//           backgroundColor: Colors.green, colorText: Colors.white);
//       Get.offAll(HomeNavScreen());
//     } else {
//       Get.snackbar("Error", response.responseData['message'] ?? "Invalid OTP",
//           backgroundColor: Colors.red, colorText: Colors.white);
//     }
//   } catch (e, s) {
//     logger.e("❌ verifyOTP Error", error: e, stackTrace: s);
//     Get.snackbar("Error", "Something went wrong!",
//         backgroundColor: Colors.red, colorText: Colors.white);
//   } finally {
//     isLoading.value = false;
//   }
// }

  /// ✅ Resend OTP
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
