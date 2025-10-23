import 'dart:async';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/feature/user/userInfoModel.dart';

class UserController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  var isLoading = false.obs;
  RxList<UserInfoModel> userList = <UserInfoModel>[].obs; // List of users
  var errorMessage = ''.obs;
  final logger = Logger(printer: PrettyPrinter(methodCount: 2));
  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    userList.clear(); // Clear the list before fetching
    await preferencesHelper.init();
    String url = Utils.baseUrl + Utils.getAllUsers;

    try {
      isLoading.value = true;

      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );
      var responseData = response.responseData;
      logger.i(responseData);
      logger.d(
          "🐛 📥 user token is : ${preferencesHelper.getString('userToken')}");
      logger.d("🐛 📥 Raw Response Code: ${response.statusCode}");
      logger.d("🐛 📥 Raw Response Body: ${response.responseData}");

      if (responseData is List<dynamic>) {
        // Handle direct list of users
        userList.value = responseData
            .map((json) => UserInfoModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else if (responseData is Map<String, dynamic> &&
          responseData['userInfo'] is List<dynamic>) {
        // Handle list under "userInfo" key
        userList.value = (responseData['userInfo'] as List<dynamic>)
            .map((json) => UserInfoModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        // Get.snackbar("Error", "Unexpected response format");
        logger.e("Error:" "Unexpected response format");
      }
    } catch (e) {
      logger.e("Exception: $e");
      // Get.snackbar("Error", "An unexpected error occurred.");
      logger.e("Error:" "An unexpected error occurred.");
    } finally {
      isLoading.value = false;
    }
  }
}
