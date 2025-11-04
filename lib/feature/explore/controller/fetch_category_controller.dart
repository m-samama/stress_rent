import 'dart:async';
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/explore/model/explore_search_modal.dart';
import 'package:stress_rant/feature/explore/model/exploreeeeeModal.dart';
import 'package:stress_rant/feature/explore/model/stressor_response.dart' hide StressorResult;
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






class ExploreSearchController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  /// 🔄 Loading state
  var isLoading = false.obs;

  /// 📦 Search results list
  RxList<StressorResultexplore> results = <StressorResultexplore>[].obs;

  /// 🧠 Metadata info
  Rx<StressorsMetadata?> metadata = Rx<StressorsMetadata?>(null);

  /// ⏳ Debounce timer for smooth typing
  Timer? _debounce;

  /// 🧹 Clear old results
  void clearResults() {
    results.clear();
    metadata.value = null;
  }

  /// 🧾 Check if no data found
  bool get hasNoResults => results.isEmpty && !isLoading.value;

  /// 🌐 Fetch explore stressors results from API
  Future<void> fetchExploreResults(String query) async {
    if (query.trim().isEmpty) {
      clearResults();
      return;
    }

    clearResults();
    await preferencesHelper.init();

    try {
      isLoading.value = true;

      // 🔗 API URL
      final String url = "${Utils.baseUrl}${Utils.getexploreSearch}$query";
      logger.i("🌐 Fetching explore results → $url");

      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      final responseData = response.responseData;
      logger.i("📩 API Response: $responseData");

      if (responseData is Map<String, dynamic>) {
        final searchResponse = StressorsResponse.fromJson(responseData);

        if (searchResponse.data.results.isNotEmpty) {
          results.assignAll(searchResponse.data.results);
          metadata.value = searchResponse.data.metadata;

          logger.i(
              "✅ Explore search success — Total: ${results.length}, Query: ${metadata.value?.query}");
        } else {
          Get.snackbar("No Results", "No stressors found for this query.");
          logger.w("⚠️ No stressors found for $query");
        }
      } else {
        Get.snackbar("Error", "Unexpected response format from server.");
        logger.e("Error: Unexpected response format from server.");
      }
    } catch (e, stack) {
      logger.e("❌ Exception: $e", error: e, stackTrace: stack);
      Get.snackbar("Error", "Something went wrong while searching stressors.");
    } finally {
      isLoading.value = false;
    }
  }

  /// 💨 Debounced search — triggers after typing delay
  void onSearchChanged(String query) {
    // cancel old debounce
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    // run after 500ms delay
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.trim().isNotEmpty) {
        fetchExploreResults(query);
      } else {
        clearResults();
      }
    });
  }

  @override
  void onClose() {
    _debounce?.cancel();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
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