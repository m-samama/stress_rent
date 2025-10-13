import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/feature/follower/model/follow_model.dart';

class FollowerController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  var isLoading = false.obs;

  Rx<FollowResponse?> followerResponse = Rx<FollowResponse?>(null);
  Rx<FollowResponse?> followingResponse = Rx<FollowResponse?>(null);

  Future<void> fetchFollowers() async {
    isLoading.value = true;
    try {
      await preferencesHelper.init();

      String url = Utils.baseUrl + Utils.follower; // ✅ Base URL use
      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      logger.i("📥 Followers Response: ${response.responseData}");

      if (response.isSuccess && response.responseData is Map<String, dynamic>) {
        followerResponse.value = FollowResponse.fromJson(response.responseData);
      }
    } catch (e) {
      logger.e("❌ Error fetching followers: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchFollowing() async {
    isLoading.value = true;
    try {
      await preferencesHelper.init();

      String url = Utils.baseUrl + Utils.following; // ✅ Base URL use
      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      logger.i("📥 Following Response: ${response.responseData}");

      if (response.isSuccess && response.responseData is Map<String, dynamic>) {
        followingResponse.value =
            FollowResponse.fromJson(response.responseData);
      }
    } catch (e) {
      logger.e("❌ Error fetching following: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ✅ Yeh method add kar diya
  void handleMenuAction(String action, String userId) {
    switch (action) {
      case "Invite":
        logger.i("Invite user: $userId");
        Get.snackbar("Info", "Invite feature not implemented yet");
        break;

      case "Nudge":
        logger.i("Nudge user: $userId");
        Get.snackbar("Info", "Nudge feature not implemented yet");
        break;

      case "Unfollow":
        logger.i("Unfollow user: $userId");
        unfollowUser(userId);
        break;

      case "Block":
        logger.i("Block user: $userId");
        Get.snackbar("Info", "Block feature not implemented yet");
        break;
    }
  }

  // ✅ Unfollow function (abhi dummy, baad me API call dalenge)
  Future<void> unfollowUser(String userId) async {
    try {
      // TODO: unfollow API call lagana hai
      logger.i("🚀 Unfollowed user: $userId");

      // Refresh following list
      await fetchFollowing();

      Get.snackbar("Success", "User unfollowed");
    } catch (e) {
      logger.e("❌ Error unfollowing user: $e");
      Get.snackbar("Error", "Failed to unfollow user");
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchFollowers();
    fetchFollowing();
  }
}


// class FollowerController extends GetxController {
//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final Logger logger = Logger();
//   var isLoading = false.obs;
//   final searchQuery = ''.obs;

//   Rx<FollowResponse?> followerResponse = Rx<FollowResponse?>(null);
//   Rx<FollowResponse?> followingResponse = Rx<FollowResponse?>(null);

//   Future<void> fetchFollowers() async {
//     isLoading.value = true;
//     try {
//       await preferencesHelper.init();
//       final response = await NetworkCaller().getRequest(
//         'https://stress-rent.vercel.app/api/v1/follow/follower', // Corrected URL
//         token: preferencesHelper.getString('userToken'),
//       );

//       logger.i('📥 Full follower response: ${response.responseData}');

//       if (response.isSuccess && response.responseData is Map<String, dynamic>) {
//         followerResponse.value = FollowResponse.fromJson(response.responseData);
//         logger.i('✅ Followers fetched: ${followerResponse.value?.result?.follow?.length ?? 0}');
//         logger.d('👥 Followers usernames: ${followerResponse.value?.result?.follow?.map((e) => e.follower?.username).toList() ?? []}');
//         if (followerResponse.value?.result?.follow?.isEmpty ?? true) {
//           Get.snackbar('Info', 'No followers found');
//         }
//       } else {
//         followerResponse.value = null;
//         Get.snackbar('Error', response.errorMessage ?? 'Failed to fetch followers');
//         logger.w('⚠️ Failed to fetch followers: ${response.errorMessage}');
//       }
//     } catch (e, stackTrace) {
//       logger.e('❌ Error fetching followers: $e', stackTrace: stackTrace);
//       followerResponse.value = null;
//       Get.snackbar('Error', 'An unexpected error occurred: $e');
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> fetchFollowing() async {
//     isLoading.value = true;
//     try {
//       await preferencesHelper.init();
//       final response = await NetworkCaller().getRequest(
//         'https://stress-rent.vercel.app/api/v1/follow/following',
//         token: preferencesHelper.getString('userToken'),
//       );

//       logger.i('📥 Full following response: ${response.responseData}');

//       if (response.isSuccess && response.responseData is Map<String, dynamic>) {
//         followingResponse.value = FollowResponse.fromJson(response.responseData);
//         logger.i('✅ Following fetched: ${followingResponse.value?.result?.follow?.length ?? 0}');
//         logger.d('➡ Following usernames: ${followingResponse.value?.result?.follow?.map((e) => e.following?.username).toList() ?? []}');
//         if (followingResponse.value?.result?.follow?.isEmpty ?? true) {
//           Get.snackbar('Info', 'No following found');
//         }
//       } else {
//         followingResponse.value = null;
//         Get.snackbar('Error', response.errorMessage ?? 'Failed to fetch following');
//         logger.w('⚠️ Failed to fetch following: ${response.errorMessage}');
//       }
//     } catch (e, stackTrace) {
//       logger.e('❌ Error fetching following: $e', stackTrace: stackTrace);
//       followingResponse.value = null;
//       Get.snackbar('Error', 'An unexpected error occurred: $e');
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   void handleMenuAction(String action, String userId) {
//     switch (action) {
//       case 'Invite':
//         logger.i('Invite user: $userId');
//         Get.snackbar('Info', 'Invite feature not implemented yet');
//         break;
//       case 'Nudge':
//         logger.i('Nudge user: $userId');
//         Get.snackbar('Info', 'Nudge feature not implemented yet');
//         break;
//       case 'Unfollow':
//         logger.i('Unfollow user: $userId');
//         unfollowUser(userId);
//         break;
//       case 'Block':
//         logger.i('Block user: $userId');
//         Get.snackbar('Info', 'Block feature not implemented yet');
//         break;
//     }
//   }

//   Future<void> unfollowUser(String userId) async {
//     try {
//       // Placeholder for API call
//       // await NetworkCaller().postRequest(
//       //   'https://stress-rent.vercel.app/api/v1/follow/unfollow',
//       //   body: {'userId': userId},
//       //   token: preferencesHelper.getString('userToken'),
//       // );
//       await fetchFollowing(); // Refresh following list
//       Get.snackbar('Success', 'Unfollowed user');
//     } catch (e) {
//       logger.e('Error unfollowing user: $e');
//       Get.snackbar('Error', 'Failed to unfollow user');
//     }
//   }

//   @override
//   void onInit() {
//     super.onInit();
//     fetchFollowers();
//     fetchFollowing();
//   }
// }