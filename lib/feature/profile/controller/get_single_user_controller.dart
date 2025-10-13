import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/profile/model/profile_model.dart';
import '../../../../core/helper/sheared_prefarences_helper.dart';
import '../../../../core/network_caller/service/service.dart';
import '../../../../core/network_caller/utils/utils.dart';

class FetchSingleUserProfileController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();
  Rx<UserProfile?> profileResponse = Rx<UserProfile?>(null);
  var isProfileDetailsAvailable = false.obs;

  // Future<void> fetchSingleProfileDetails(String id) async {
  //   await preferencesHelper.init();

  //   try {
  //     isProfileDetailsAvailable.value = true;

  //     String url = Utils.baseUrl + Utils.fetchSingleUserProfile(id);
  //     final response = await NetworkCaller().getRequest(
  //       url,
  //       token: preferencesHelper.getString('userToken'),
  //     );

  //     var responseData = response.responseData;

  //     logger.i(responseData);

  //     if (responseData is Map<String, dynamic>) {
  //       profileResponse.value = UserProfile.fromJson(responseData);
  //       logger.i("${profileResponse.value?.username}");
  //       debugPrint("+++++++++++++++++++++++++++++++✅ Club ID: ${profileResponse.value?.userInterests.isEmpty}");
  //     } else {
  //       Get.snackbar("Error", "Unexpected response format");
  //     }
  //   } catch (e) {
  //     logger.e("Exception: $e");
  //     Get.snackbar("Error", "An unexpected error occurred.");
  //   } finally {
  //     isProfileDetailsAvailable.value = false;
  //   }
  // }


  // @override
  // void onInit() {
  //   super.onInit();
  //   fetchProfileDetails(id);
  // }
}