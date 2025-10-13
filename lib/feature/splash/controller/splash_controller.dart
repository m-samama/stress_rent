import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../auth/screens/sign_in_screen.dart';
import '../../bottom_nav/screens/home_nav_screen.dart';

class SplashController extends GetxController {
  Timer? timer;
  final preferencesHelper = SharedPreferencesHelper();

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    await preferencesHelper.init();
    final String? token = preferencesHelper.getString('userToken');

    debugPrint('THE TOKEN_________________________________________________________$token');

    timer = Timer(const Duration(seconds: 2), () {
      if (token != null && token.isNotEmpty) {
        Get.offAll(() => HomeNavScreen());
      } else {
        Get.offAll(()=> SignInScreen());
      }
    });
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
