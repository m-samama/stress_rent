import 'dart:convert';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/explore/model/exploreeeeeModal.dart';
import 'package:stress_rant/feature/explore/model/stressor_response.dart';
import 'package:stress_rant/feature/home/model/fetch_posts_modal.dart';
import 'package:stress_rant/feature/home/model/post_response.dart';
import '../../../../core/helper/sheared_prefarences_helper.dart';
import '../../../../core/network_caller/service/service.dart';
import '../../../../core/network_caller/utils/utils.dart';
import '../model/single_stressor_response.dart';

import 'package:get/get.dart';
import 'package:logger/logger.dart';


class FetchSingleStressorController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  Rx<PostItemResponse1?> postResponse = Rx<PostItemResponse1?>(null);
  var isLoading = false.obs;

  Future<void> fetchSingleStressorDetails(String id) async {
    await preferencesHelper.init();
    try {
      isLoading.value = true;

      final url = Utils.baseUrl + Utils.fetchSingleStressor(id);
      logger.i("Fetching posts for stressor ID: $id → $url");

   final response = await NetworkCaller().getRequest(
  url,
  token: preferencesHelper.getString('userToken'),
);

print("🔥 FULL API RESPONSE: ${response.responseData}");

      final responseData = response.responseData;
      logger.i("API Response: $responseData");

      if (responseData is Map<String, dynamic>) {
        /// ✅ Case: API returns nested { "data": { "data": [ ... ] } }
        if (responseData["data"] is Map<String, dynamic> &&
            responseData["data"]["data"] != null) {
          postResponse.value = PostItemResponse1.fromJson(responseData);

        /// ✅ Case: API returns flat { "data": [ ... ] }
        } else if (responseData["data"] is List) {
          postResponse.value = PostItemResponse1(
            status: responseData["status"],
            message: responseData["message"],
            data: responseData["data"]
                .map<Post1>((x) => Post1.fromJson(x))
                .toList(),
          );
        } else {
          Get.snackbar("Error", "Unexpected response structure");
        }
      } else {
        Get.snackbar("Error", "Invalid response format");
      }
    } catch (e) {
      logger.e("Exception: $e");
      Get.snackbar("Error", "Failed to load posts");
    } finally {
      isLoading.value = false;
    }
  }
}


// // class FetchSingleStressorController extends GetxController {
//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final Logger logger = Logger();
//   Rx<PostItem?> postResponse = Rx<PostItem?>(null);
//   var isSingleStressorAvailable = false.obs;

//   var selectedStressorId = "".obs;

//   Future<void> fetchSingleStressorDetails(String id) async {
//     await preferencesHelper.init();

//     try {
//       postResponse.value = null;

//       isSingleStressorAvailable.value = true;

//       String url = Utils.baseUrl + Utils.fetchSingleStressor(id);
//       final response = await NetworkCaller().getRequest(
//         url,
//         token: preferencesHelper.getString('userToken'),
//       );

//       var responseData = response.responseData;

//       logger.i(responseData);

//       if (responseData is Map<String, dynamic>) {
//         postResponse.value = PostItem.fromJson(responseData);
//         logger.i("${postResponse.value}");
//       } else {
//         Get.snackbar("Error", "Unexpected response format");
//       }
//     } catch (e) {
//       logger.e("Exception: $e");
//       Get.snackbar("Error", "An unexpected error occurred.");
//     } finally {
//       isSingleStressorAvailable.value = false;
//     }
//   }
// }