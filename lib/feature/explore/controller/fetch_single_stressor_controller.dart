import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/explore/model/exploreeeeeModal.dart';

import '../../../../core/helper/sheared_prefarences_helper.dart';
import '../../../../core/network_caller/service/service.dart';
import '../../../../core/network_caller/utils/utils.dart';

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

      print("FULL API RESPONSE: ${response.responseData}");

      final responseData = response.responseData;
      logger.i("API Response: $responseData");

      if (responseData is Map<String, dynamic>) {
        if (responseData["data"] is Map<String, dynamic> &&
            responseData["data"]["data"] != null) {
          postResponse.value = PostItemResponse1.fromJson(responseData);

        } else if (responseData["data"] is List) {
          postResponse.value = PostItemResponse1(
            status: responseData["status"],
            message: responseData["message"],
            data: responseData["data"]
                .map<Post1>((x) => Post1.fromJson(x))
                .toList(),
          );
        } else {
          // Get.snackbar("Error", "Unexpected response structure");
           logger.e("Error" "Unexpected response structure");
        }
      } else {
        // Get.snackbar("Error", "Invalid response format");
          logger.e("Error" "Invalid response format");
      }
    } catch (e) {
      logger.e("Exception: $e");
      // Get.snackbar("Error", "Failed to load posts");
       logger.e("Error" "Failed to load posts");
    } finally {
      isLoading.value = false;
    }
  }
}
