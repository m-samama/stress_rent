import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/feature/auth/screens/sign_in_screen.dart';
import 'package:stress_rant/feature/profile/model/logout.dart';


class LogoutController extends GetxController {
  var isLoggingOut = false.obs;

  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  Future<void> logoutUser() async {
    await preferencesHelper.init();

    try {
      isLoggingOut(true);

      final token = preferencesHelper.getString('userToken');
      if (token == null || token.isEmpty) {
        Get.snackbar('Error', 'User not authenticated!');
        return;
      }

      final url = Uri.parse(Utils.baseUrl + Utils.logout);
      logger.i("🌍 Logging out from: $url");

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      logger.i("📥 Logout Response: ${response.statusCode} - ${response.body}");

      if (response.statusCode == 200) {
        final data = LogoutResponse.fromJson(jsonDecode(response.body));

        if (data.status == 200) {
          // ✅ clear saved session/token
          await preferencesHelper.clear();

          logger.i("✅ Logout successful: ${data.message}");
          Get.snackbar('Success', data.message ?? 'Logout successful');

          // ✅ Navigate to SignIn screen
          Get.offAll(() => SignInScreen());
        } else {
          Get.snackbar('Error', data.message ?? 'Logout failed');
        }
      } else {
        logger.e("❌ Logout failed: ${response.body}");
        Get.snackbar('Error', 'Logout failed (${response.statusCode})');
      }
    } on SocketException catch (e) {
      logger.e("📡 Network Error: $e");
      Get.snackbar('Network Error', 'Could not connect to server.');
    } catch (e) {
      logger.e("🔥 Exception during logout: $e");
      Get.snackbar('Error', e.toString());
    } finally {
      isLoggingOut(false);
    }
  }
}
