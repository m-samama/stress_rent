import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/auth/controller/stressor_icon_controller.dart';
import 'package:stress_rant/feature/auth/model/login_modal.dart';
import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';
import '../../bottom_nav/screens/home_nav_screen.dart';
import '../../profile/controller/fetch_profile_controller.dart';
import '../../profile/controller/profile_bar_controller.dart';

class SignInController extends GetxController {
  var isEyeOpen = false.obs;

  // Focus Nodes
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  final iconController = Get.put(StressorIconController());
  final barController = Get.put(BarController());
  final fetchProfile = Get.put(FetchProfileController());

  void updateEye() {
    isEyeOpen.value = !isEyeOpen.value;
  }

  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final Logger logger = Logger();

  Rx<LoginResponse?> loginResponse = Rx<LoginResponse?>(null);
  RxBool isLoading = false.obs;

  Future<void> logIn() async {
    await preferencesHelper.init();

    Map<String, dynamic> login = {
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
    };
    debugPrint("📤 Sending Registration Payload: $login");
    try {
      isLoading.value = true;
      String url = Utils.baseUrl + Utils.login;

      final response = await NetworkCaller().postRequest(
        url,
        body: login,
      );
      if (response.isSuccess) {
        final loginData = LoginResponse.fromJson(response.responseData);
        loginResponse.value = loginData;

        // ✅ Save token
        await preferencesHelper.clear();
        await preferencesHelper.setString("userToken", loginData.token);

        // ✅ Save user info in prefs
        await preferencesHelper.setString(
          'UserInfo',
          jsonEncode(loginData.user.toJson()),
        );

        emailController.clear();
        passwordController.clear();

        // ✅ Navigate
        Get.snackbar("Success", loginData.message,
            backgroundColor: Colors.green, colorText: Colors.white);

        await fetchProfile.fetchProfileDetails();
        barController.selectedIcon();
        await iconController.fetchStressorIcons();

        Get.offAll(() => HomeNavScreen());

        debugPrint("✅ Login Success!");
        debugPrint("👤 User: ${loginData.user.username}");
        debugPrint("📧 Email: ${loginData.user.email}");
        debugPrint("🎭 Role: ${loginData.user.role}");
        debugPrint("🔑 Token: ${loginData.token}");
      }
// ❌ Wrong credentials
      else if (response.statusCode == 401 ||
          (response.responseData['message']
                  ?.toString()
                  .toLowerCase()
                  .contains("invalid") ??
              false)) {
        Get.snackbar(
          "Login Failed",
          "Invalid email or password",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
// ❌ Any other API error
      else {
        Get.snackbar(
          "Error",
          response.responseData['message'] ?? "Something went wrong!",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }

      // if (response.isSuccess) {
      //   final loginData = LoginResponse.fromJson(response.responseData);
      //   loginResponse.value = loginData;

      //   // ✅ Save token
      //   await preferencesHelper.clear();
      //   await preferencesHelper.setString("userToken", loginData.token);

      //   // ✅ Save user info in prefs
      //   await preferencesHelper.setString(
      //     'UserInfo',
      //     jsonEncode(loginData.user.toJson()),
      //   );

      //   // await preferencesHelper.setString(
      //   //   'UserInfo',
      //   //   jsonEncode(loginData.user),
      //   // );

      //   emailController.clear();
      //   passwordController.clear();

      //   // ✅ Navigate
      //   Get.snackbar("Success", loginData.message,
      //       backgroundColor: Colors.green, colorText: Colors.white);

      //   await fetchProfile.fetchProfileDetails();
      //   barController.selectedIcon();
      //   await iconController.fetchStressorIcons();

      //   Get.offAll(() => HomeNavScreen());

      //   logger.i("User: ${loginData.user.username}");
      //   logger.i("Role: ${loginData.user.role}");
      //   logger.i("Token: ${loginData.token}");
      // }

      // else if (response.statusCode == 401 &&
      //     response.responseData['message'] == 'Invalid credentials') {
      //   Get.snackbar("Warning", "Invalid credentials",
      //       backgroundColor: Colors.red, colorText: Colors.white);
      // } else {
      //   Get.snackbar("Warning", "Please check your internet connection!",
      //       backgroundColor: Colors.red, colorText: Colors.white);
      // }
    } catch (e) {
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
