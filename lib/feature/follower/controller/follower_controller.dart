import 'dart:convert';
import 'package:get/get.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';

import 'package:flutter/material.dart';
import 'package:stress_rant/feature/profile/model/get_profile_modal.dart';

class FollowController extends GetxController {
  /// Stores which users are followed (userId: true/false)
  final RxMap<String, bool> followStatus = <String, bool>{}.obs;

  /// SharedPreferences helper for caching follow state
  final SharedPreferencesHelper _helper = SharedPreferencesHelper();

  /// Loading indicator
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadFollowStatus();
  }

  /// Check if user is followed or not
  bool isFollowing(String userId) {
    return followStatus[userId] ?? false;
  }

  /// Load saved follow state from local storage
  Future<void> _loadFollowStatus() async {
    await _helper.init();
    final savedFollowStatus = _helper.getString('followStatus');
    if (savedFollowStatus != null) {
      followStatus
          .addAll(Map<String, bool>.from(jsonDecode(savedFollowStatus)));
    }
  }

  /// Save follow state to local storage
  Future<void> _saveFollowStatus() async {
    await _helper.setString('followStatus', jsonEncode(followStatus));
  }

  /// 🟢 FOLLOW USER
  Future<void> followUser(String followerId) async {
    if (isLoading.value) return;
    isLoading.value = true;

    await _helper.init();
    final token = _helper.getString('userToken');
    final url = "${Utils.baseUrl}/follow/create/$followerId";

    try {
      print("➡️ Sending Follow Request: $url");
      final response = await NetworkCaller().postRequest(
        url,
        token: token,
        body: {}, // empty body
      );

      print("📩 Follow API Response: ${response.responseData}");

      if (response.isSuccess &&
          (response.statusCode == 200 || response.statusCode == 201)) {
        final followResponse = FollowResponse1.fromJson(response.responseData);

        followStatus[followerId] = true;
        await _saveFollowStatus();

        Get.snackbar(
          "Follow",
          followResponse.message.isNotEmpty
              ? followResponse.message
              : "Followed successfully",
          backgroundColor: Colors.green.withOpacity(0.2),
        );
      } else if (response.statusCode == 400 &&
          response.responseData['message'] == "Already following this user") {
        followStatus[followerId] = true;
        await _saveFollowStatus();

        Get.snackbar(
          "Info",
          "You are already following this user",
          backgroundColor: Colors.orange.withOpacity(0.2),
        );
      } else {
        Get.snackbar(
          "Error",
          response.responseData['message'] ?? "Failed to follow user",
          backgroundColor: Colors.red.withOpacity(0.2),
        );
      }
    } catch (e) {
      print("❌ Follow Exception: $e");
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        backgroundColor: Colors.red.withOpacity(0.2),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// 🔴 UNFOLLOW USER
  Future<void> unfollowUser(String userId) async {
    if (isLoading.value) return;
    isLoading.value = true;

    await _helper.init();
    final token = _helper.getString('userToken');
    final url = "${Utils.baseUrl}/follow/unfollow/$userId";

    try {
      print("➡️ Sending Unfollow Request: $url");
      final response = await NetworkCaller().deleteRequest(
        url,
        token: token,
      );

      print("📩 Unfollow API Response: ${response.responseData}");

      if (response.isSuccess && response.statusCode == 200) {
        followStatus[userId] = false;
        await _saveFollowStatus();

        Get.snackbar(
          "Unfollow",
          "User unfollowed successfully",
          backgroundColor: Colors.green.withOpacity(0.2),
        );
      } else {
        Get.snackbar(
          "Error",
          response.responseData['message'] ?? "Failed to unfollow user",
          backgroundColor: Colors.red.withOpacity(0.2),
        );
      }
    } catch (e) {
      print("❌ Unfollow Exception: $e");
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        backgroundColor: Colors.red.withOpacity(0.2),
      );
    } finally {
      isLoading.value = false;
    }
  }
}


// class FollowController extends GetxController {
//   // Reactive map for follow status
//   final RxMap<String, bool> followStatus = <String, bool>{}.obs;
//   final SharedPreferencesHelper _helper = SharedPreferencesHelper();
//   final RxBool isLoading = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     // Load follow status from SharedPreferences on initialization
//     _loadFollowStatus();
//   }

//   bool isFollowing(String userId) {
//     print('Checking isFollowing for userId: $userId, status: ${followStatus[userId] ?? false}');
//     return followStatus[userId] ?? false;
//   }

//   Future<void> _loadFollowStatus() async {
//     final savedFollowStatus = await _helper.getString('followStatus');
//     if (savedFollowStatus != null) {
//       followStatus.addAll(Map<String, bool>.from(jsonDecode(savedFollowStatus)));
//     }
//   }

//   Future<void> _saveFollowStatus() async {
//     await _helper.setString('followStatus', jsonEncode(followStatus));
//   }

//   Future<void> followUser(String followerId) async {
//     if (isLoading.value) return; // Prevent multiple requests
//     isLoading.value = true;

//     final url = "${Utils.baseUrl}/follow/create/$followerId";
//     final token = _helper.getString('userToken');

//     try {
//       print('Following user: $followerId, URL: $url, Token: $token, Body: {}');
//       final response = await NetworkCaller().postRequest(
//         url,
//         token: token,
//         body: {}, // Empty JSON object
//       );

//       print('Follow response status: ${response.statusCode}');
//       print('Follow response body: ${response.responseData}');

//       if (response.isSuccess) {
//         followStatus[followerId] = true;
//         await _saveFollowStatus();
//         Get.snackbar("Success", "User followed successfully");
//       } else {
//         // Handle "Already following this user" error
//         if (response.statusCode == 400 &&
//             response.responseData['message'] == "Already following this user") {
//           followStatus[followerId] = true; // Sync local state with server
//           await _saveFollowStatus();
//           Get.snackbar("Info", "You are already following this user");
//         } else {
//           Get.snackbar("Error", response.responseData['message'] ?? "Failed to follow user");
//         }
//       }
//     } catch (e) {
//       print('Follow error: $e');
//       Get.snackbar("Error", "Exception: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> unfollowUser(String userId) async {
//     if (isLoading.value) return; // Prevent multiple requests
//     isLoading.value = true;

//     final url = "${Utils.baseUrl}/follow/unfollow/$userId";
//     final token = _helper.getString('userToken');

//     try {
//       print('Unfollowing user: $userId, URL: $url, Token: $token, Body: null');
//       final response = await NetworkCaller().deleteRequest(
//         url,
//         token: token,
//         body: null, // No body for DELETE request
//       );

//       print('Unfollow response status: ${response.statusCode}');
//       print('Unfollow response body: ${response.responseData}');

//       if (response.isSuccess) {
//         followStatus[userId] = false;
//         await _saveFollowStatus();
//         Get.snackbar("Success", "User unfollowed successfully");
//       } else {
//         Get.snackbar("Error", response.responseData['message'] ?? "Failed to unfollow user");
//       }
//     } catch (e) {
//       print('Unfollow error: $e');
//       Get.snackbar("Error", "Exception: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }


// }