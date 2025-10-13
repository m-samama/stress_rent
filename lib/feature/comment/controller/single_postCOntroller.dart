import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';

import '../../home/model/post_response.dart';

class SinglePostController extends GetxController {
  final Logger logger = Logger();
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  RxList<Comment> comments = <Comment>[].obs;

  Future<void> fetchSinglePostComments(String postId) async {
    isLoading.value = true;
    errorMessage.value = '';
    comments.clear();

    final url = "${Utils.baseUrl}/post/$postId";
    logger.i("Fetching comments from: $url");

    try {
      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      logger.d("Raw response: ${response.responseData}");

      if (response.isSuccess) {
        // Handle both cases: responseData as full response or just result
        Map<String, dynamic> result;
        if (response.responseData.containsKey('result')) {
          result = response.responseData['result'] as Map<String, dynamic>;
        } else {
          result = response.responseData as Map<String, dynamic>;
        }

        if (result.containsKey('comment') && result['comment'] is List) {
          final commentList = (result['comment'] as List<dynamic>)
              .map((commentJson) {
            try {
              return Comment.fromJson(commentJson as Map<String, dynamic>);
            } catch (e, stacktrace) {
              logger.e("Error parsing comment: $commentJson", error: e, stackTrace: stacktrace);
              return null;
            }
          })
              .where((comment) => comment != null)
              .cast<Comment>()
              .toList();

          if (commentList.isNotEmpty) {
            comments.assignAll(commentList);
            logger.i("Comments fetched successfully: ${comments.length} comments");
          } else {
            errorMessage.value = 'No valid comments found';
            logger.w("No valid comments in response: ${result}");
          }
        } else {
          errorMessage.value = 'No comments found in response';
          logger.w("No comments in response: ${result}");
        }
      } else {
        errorMessage.value = response.responseData['message'] ?? 'Failed to fetch comments';
        logger.w("Comment fetch failed: ${response.responseData}");
      }
    } catch (e, stacktrace) {
      errorMessage.value = "Exception: $e";
      logger.e("Exception occurred while fetching comments", error: e, stackTrace: stacktrace);
    } finally {
      isLoading.value = false;
    }
  }
}