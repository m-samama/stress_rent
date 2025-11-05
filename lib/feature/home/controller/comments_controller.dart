import 'dart:convert';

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
      print("FULL API RESPONSE: ${res.responseData}");

      logger.i("API Raw Response: ${res.responseData}");

      final data = res.responseData;

      if (data is Map<String, dynamic>) {
        response.value = PostWithCommentsResponse.fromJson(data);
      } else {
        // Get.snackbar("Error", "Invalid response format");
         logger.e("Error" "Invalid response format");
        logger.e("Invalid response: $data");
      }
    } catch (e) {
      logger.e("Exception: $e");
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

class CommentLikeController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  final RxMap<String, bool> likedMap = <String, bool>{}.obs;
  final RxMap<String, bool> dislikedMap = <String, bool>{}.obs;
  final RxMap<String, int> likeCountMap = <String, int>{}.obs;
  final RxMap<String, int> dislikeCountMap = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedLikes();
  }

  // ---------------- Local Load & Save ----------------

  Future<void> _loadSavedLikes() async {
    await preferencesHelper.init();
    likedMap.assignAll(_decodeBoolMap(preferencesHelper.getString('likedMap')));
    dislikedMap.assignAll(_decodeBoolMap(preferencesHelper.getString('dislikedMap')));
    likeCountMap.assignAll(_decodeIntMap(preferencesHelper.getString('likeCountMap')));
    dislikeCountMap.assignAll(_decodeIntMap(preferencesHelper.getString('dislikeCountMap')));
  }

  Map<String, bool> _decodeBoolMap(String? jsonStr) {
    if (jsonStr == null) return {};
    final decoded = Map<String, dynamic>.from(jsonDecode(jsonStr));
    return decoded.map((k, v) => MapEntry(k, v == true));
  }

  Map<String, int> _decodeIntMap(String? jsonStr) {
    if (jsonStr == null) return {};
    final decoded = Map<String, dynamic>.from(jsonDecode(jsonStr));
    return decoded.map((k, v) => MapEntry(k, (v ?? 0) as int));
  }

  Future<void> _saveState() async {
    await preferencesHelper.init();
    await preferencesHelper.setString('likedMap', jsonEncode(likedMap));
    await preferencesHelper.setString('dislikedMap', jsonEncode(dislikedMap));
    await preferencesHelper.setString('likeCountMap', jsonEncode(likeCountMap));
    await preferencesHelper.setString('dislikeCountMap', jsonEncode(dislikeCountMap));
  }

  // ---------------- LIKE ----------------
  Future<void> toggleLike({
    required String postId,
    required String commentId,
    required int currentLikes,
    required int currentDislikes,
  }) async {
    final alreadyLiked = likedMap[commentId] ?? false;

    // ⚡ agar already true hai to kuch mat karo (sirf true hi rahe)
    if (alreadyLiked) {
      return;
    }

    // ✅ first time like (true karna hamesha)
    likedMap[commentId] = true;
    likeCountMap[commentId] = currentLikes + 1;

    // agar dislike tha pehle, hata do
    if (dislikedMap[commentId] == true) {
      dislikedMap[commentId] = false;
      dislikeCountMap[commentId] = (currentDislikes > 0 ? currentDislikes - 1 : 0);
    }

    await _saveState();

    // sirf pehli dafa API call
    await _sendLikeRequest(postId, commentId);
  }

  // ---------------- DISLIKE ----------------
  Future<void> toggleDislike({
    required String postId,
    required String commentId,
    required int currentLikes,
    required int currentDislikes,
  }) async {
    final alreadyDisliked = dislikedMap[commentId] ?? false;

    // ⚡ agar already false (matlab pehle se disliked hai) to kuch mat karo
    if (alreadyDisliked) {
      return;
    }

    // ✅ first time dislike (false set karna hamesha)
    dislikedMap[commentId] = true;
    dislikeCountMap[commentId] = currentDislikes + 1;

    // agar like tha pehle, hata do
    if (likedMap[commentId] == true) {
      likedMap[commentId] = false;
      likeCountMap[commentId] = (currentLikes > 0 ? currentLikes - 1 : 0);
    }

    await _saveState();

    // sirf pehli dafa API call
    await _sendLikeRequest(postId, commentId);
  }

  // ---------------- API ----------------
  Future<void> _sendLikeRequest(String postId, String commentId) async {
    try {
      await preferencesHelper.init();
      final url = Utils.baseUrl + Utils.postlike;
      final body = {"postId": postId, "commentId": commentId};
      final token = preferencesHelper.getString('userToken');

      final res = await NetworkCaller().postRequest(url, body: body, token: token);
      logger.i("✅ API response: ${res.responseData}");
    } catch (e) {
      logger.e("❌ API Error: $e");
    }
  }
}



// class CommentLikeController extends GetxController {
//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final Logger logger = Logger();

//   final RxMap<String, bool> likedMap = <String, bool>{}.obs;
//   final RxMap<String, bool> dislikedMap = <String, bool>{}.obs;
//   final RxMap<String, int> likeCountMap = <String, int>{}.obs;
//   final RxMap<String, int> dislikeCountMap = <String, int>{}.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _loadSavedLikes();
//   }

//   /// Load saved state from local storage
//   Future<void> _loadSavedLikes() async {
//     await preferencesHelper.init();

//     likedMap.assignAll(_decodeBoolMap(preferencesHelper.getString('likedMap')));
//     dislikedMap.assignAll(_decodeBoolMap(preferencesHelper.getString('dislikedMap')));
//     likeCountMap.assignAll(_decodeIntMap(preferencesHelper.getString('likeCountMap')));
//     dislikeCountMap.assignAll(_decodeIntMap(preferencesHelper.getString('dislikeCountMap')));
//   }

//   Map<String, bool> _decodeBoolMap(String? jsonStr) {
//     if (jsonStr == null) return {};
//     final decoded = Map<String, dynamic>.from(jsonDecode(jsonStr));
//     return decoded.map((k, v) => MapEntry(k, v == true));
//   }

//   Map<String, int> _decodeIntMap(String? jsonStr) {
//     if (jsonStr == null) return {};
//     final decoded = Map<String, dynamic>.from(jsonDecode(jsonStr));
//     return decoded.map((k, v) => MapEntry(k, (v ?? 0) as int));
//   }

//   Future<void> _saveState() async {
//     await preferencesHelper.init();
//     await preferencesHelper.setString('likedMap', jsonEncode(likedMap));
//     await preferencesHelper.setString('dislikedMap', jsonEncode(dislikedMap));
//     await preferencesHelper.setString('likeCountMap', jsonEncode(likeCountMap));
//     await preferencesHelper.setString('dislikeCountMap', jsonEncode(dislikeCountMap));
//   }

//   /// ✅ LIKE Toggle (API only first time)
//   Future<void> toggleLike({
//     required String postId,
//     required String commentId,
//     required int currentLikes,
//     required int currentDislikes,
//   }) async {
//     final alreadyLiked = likedMap[commentId] ?? false;
//     final alreadyDisliked = dislikedMap[commentId] ?? false;

//     if (alreadyLiked) {
//       // 🔹 Unlike locally — NO API CALL
//       likedMap[commentId] = false;
//       likeCountMap[commentId] = (currentLikes > 0 ? currentLikes - 1 : 0);
//       await _saveState();
//       return; // 🚫 Stop here — no API call
//     }

//     // 🔹 Like it (UI + Local)
//     likedMap[commentId] = true;
//     likeCountMap[commentId] = currentLikes + 1;

//     if (alreadyDisliked) {
//       dislikedMap[commentId] = false;
//       dislikeCountMap[commentId] = (currentDislikes > 0 ? currentDislikes - 1 : 0);
//     }

//     await _saveState();

//     // ✅ First like -> call API once
//     await _sendLikeRequest(postId, commentId);
//   }

//   /// ✅ DISLIKE Toggle (API only first time)
//   Future<void> toggleDislike({
//     required String postId,
//     required String commentId,
//     required int currentLikes,
//     required int currentDislikes,
//   }) async {
//     final alreadyLiked = likedMap[commentId] ?? false;
//     final alreadyDisliked = dislikedMap[commentId] ?? false;

//     if (alreadyDisliked) {
//       // 🔹 Undislike locally — NO API CALL
//       dislikedMap[commentId] = false;
//       dislikeCountMap[commentId] = (currentDislikes > 0 ? currentDislikes - 1 : 0);
//       await _saveState();
//       return; // 🚫 Stop here — no API call
//     }

//     // 🔹 Dislike (UI + Local)
//     dislikedMap[commentId] = true;
//     dislikeCountMap[commentId] = currentDislikes + 1;

//     if (alreadyLiked) {
//       likedMap[commentId] = false;
//       likeCountMap[commentId] = (currentLikes > 0 ? currentLikes - 1 : 0);
//     }

//     await _saveState();

//     // ✅ First dislike -> call API once
//     await _sendLikeRequest(postId, commentId);
//   }

//   /// Common API request
//   Future<void> _sendLikeRequest(String postId, String commentId) async {
//     try {
//       await preferencesHelper.init();
//       final url = Utils.baseUrl + Utils.postlike;
//       final body = {"postId": postId, "commentId": commentId};
//       final token = preferencesHelper.getString('userToken');

//       final res = await NetworkCaller().postRequest(url, body: body, token: token);
//       logger.i("✅ API response: ${res.responseData}");
//     } catch (e) {
//       logger.e("❌ API Error: $e");
//     }
//   }
// }
