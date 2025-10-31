import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/explore/model/exploreeeeeModal.dart';
import 'package:stress_rant/feature/explore/model/stressor_response.dart';
import '../../../../core/helper/sheared_prefarences_helper.dart';
import '../../../../core/network_caller/service/service.dart';
import '../../../../core/network_caller/utils/utils.dart';

import 'package:get/get.dart';
import 'package:logger/logger.dart';

class FetchCategoryController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  Rx<StressorResult1?> postResponse = Rx<StressorResult1?>(null);
  var isLoading = false.obs;

  Future<void> fetchCategoryDetails() async {
    await preferencesHelper.init();
    try {
      isLoading.value = true;
      String url = Utils.baseUrl + Utils.fetchCategories;
      logger.i("Fetching categories → $url");

      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      final responseData = response.responseData;
      logger.i("API Response: $responseData");

      if (responseData is Map<String, dynamic>) {
        postResponse.value = StressorResult1.fromJson(responseData);
      } else {
        // Get.snackbar("Error", "Unexpected response format");
         logger.e("Error:" "Unexpected response format");
      }
    } catch (e) {
      logger.e("Exception: $e");
      Get.snackbar("Error", "Failed to load categories");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchCategoryDetails();
  }
}


// class FetchCategoryController extends GetxController {
//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final Logger logger = Logger();
//   Rx<StressorResult?> postResponse = Rx<StressorResult?>(null);
//   var isProfileDetailsAvailable = false.obs;

//   var selectedStressorId = "".obs;

//   Future<void> fetchCategoryDetails() async {
//     await preferencesHelper.init();

//     try {
//       isProfileDetailsAvailable.value = true;

//       String url = Utils.baseUrl + Utils.fetchCategories;
//       final response = await NetworkCaller().getRequest(
//         url,
//         token: preferencesHelper.getString('userToken'),
//       );

//       var responseData = response.responseData;

//       logger.i(responseData);

//       if (responseData is Map<String, dynamic>) {
//         postResponse.value = StressorResult.fromJson(responseData);
//         logger.i("${postResponse.value?.stressor}");
//       } else {
//         Get.snackbar("Error", "Unexpected response format");
//       }
//     } catch (e) {
//       logger.e("Exception: $e");
//       Get.snackbar("Error", "An unexpected error occurred.");
//     } finally {
//       isProfileDetailsAvailable.value = false;
//     }
//   }


//   @override
//   void onInit() {
//     super.onInit();
//     fetchCategoryDetails();
//   }
// }