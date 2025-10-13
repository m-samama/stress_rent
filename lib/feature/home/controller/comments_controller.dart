import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/feature/home/model/comments_modal.dart';

class FetchPostCommentsController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  Rx<PostWithCommentsResponse?> response = Rx<PostWithCommentsResponse?>(null);
  var isLoading = false.obs;

  Future<void> fetchPostComments(String id) async {
    await preferencesHelper.init();
    try {
      isLoading.value = true;

      final url = Utils.baseUrl + Utils.fetchpostcomments(id);
      logger.i("Fetching Post with Comments → $url");

      final res = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );
      print("🔥 FULL API RESPONSE: ${res.responseData}");

      logger.i("🔥 API Raw Response: ${res.responseData}");

      final data = res.responseData;

      if (data is Map<String, dynamic>) {
        response.value = PostWithCommentsResponse.fromJson(data);
      } else {
        Get.snackbar("Error", "Invalid response format");
        logger.e("Invalid response: $data");
      }
    } catch (e) {
      logger.e("❌ Exception: $e");
      Get.snackbar("Error", "Failed to load post comments");
    } finally {
      isLoading.value = false;
    }
  }
}

class CreateCommentController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  var isLoading = false.obs;

  Future<void> createComment({
    required String postId,
    required String content,
    String? parentId,
  }) async {
    await preferencesHelper.init();
    try {
      isLoading.value = true;

      final url =
          Utils.baseUrl + Utils.comments; // 👈 static const '/comments/create'
      logger.i("Creating comment → $url");

      final body = {
        "postId": postId,
        "content": content,
      };

      final response = await NetworkCaller().postRequest(
        url,
        body: body,
        token: preferencesHelper.getString('userToken'),
      );

      logger.i("✅ API Response: ${response.responseData}");

      final data = response.responseData;

      if (data != null &&
          data is Map<String, dynamic> &&
          data["postId"] != null) {
        Get.snackbar("Error", "Failed to add comment");
      } else {
        Get.snackbar("Success", "Comment added successfully!");
        logger.e("Unexpected response: $data");
      }
    } catch (e) {
      logger.e("❌ Exception: $e");
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }
}

class CreateCommentreplyController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  var isLoading = false.obs;

  Future<bool> createreply({
    required String postId,
    required String content,
    String? parentId,
  }) async {
    await preferencesHelper.init();

    final url = Utils.baseUrl + Utils.comments; // /comments/create
    final request = CreateCommentRequest(
      postId: postId,
      content: content,
      parentId: parentId,
    );

    try {
      isLoading.value = true;
      logger.i("Posting comment → $url");
      logger.i("Body → ${request.toJson()}");

      final res = await NetworkCaller().postRequest(
        url,
        body: request.toJson(),
        token: preferencesHelper.getString('userToken'),
      );

      if (res.isSuccess) {
        Get.snackbar("Success", "Comment posted successfully!");
        return true;
      } else {
        Get.snackbar("Error", res.errorMessage);
        return false;
      }
    } catch (e) {
      logger.e("❌ Exception: $e");
      Get.snackbar("Error", "Failed to post comment");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
