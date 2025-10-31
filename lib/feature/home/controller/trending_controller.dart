import 'package:get/get.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/feature/home/model/trending_modal.dart';

import 'package:logger/logger.dart';

class HighlightPostsController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();
  var isLoading = false.obs;

  RxList<HighlightPost> posts = <HighlightPost>[].obs;

  Future<void> fetchHighlightPosts() async {
    posts.clear();
    await preferencesHelper.init();

    try {
      isLoading.value = true;

      //  Build the API URL
      String url = Utils.baseUrl + Utils.mostCommentedPostsEndpoint;

      final token = preferencesHelper.getString('userToken');
      if (token == null || token.isEmpty) {
        Get.snackbar("Error", "User not authenticated!");
        return;
      }

      //Call API
      final response = await NetworkCaller().getRequest(
        url,
        token: token,
      );

      var responseData = response.responseData;
      logger.i("Highlight Posts Response: $responseData");

      // Parse the response
      if (responseData is Map<String, dynamic>) {
        final highlightResponse = HighlightPostsResponse.fromJson(responseData);
        posts.assignAll(highlightResponse.data);
        logger.i(" Total Highlight Posts: ${posts.length}");
      } else {
        // Get.snackbar("Error", "Unexpected response format");
         logger.e("Error:" "Unexpected response format");
        logger.e("Response format mismatch");
      }
    } catch (e, st) {
      logger.e("Exception in fetchHighlightPosts: $e\n$st");
      Get.snackbar("Error", "An unexpected error occurred.");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchHighlightPosts();
  }
}
