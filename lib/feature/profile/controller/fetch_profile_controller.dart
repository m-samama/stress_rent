import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/profile/model/get_profile_modal.dart';
import 'package:stress_rant/feature/profile/model/user_modal.dart';
import '../../../../core/helper/sheared_prefarences_helper.dart';
import '../../../../core/network_caller/service/service.dart';
import '../../../../core/network_caller/utils/utils.dart';

/////////////PROFILE CNTROLLER///////////////////////////////////

class FetchProfileController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();
  Rx<UsersProfile?> profileResponse = Rx<UsersProfile?>(null);
  var isProfileDetailsAvailable = false.obs;

  Future<void> fetchProfileDetails() async {
    await preferencesHelper.init();

    try {
      isProfileDetailsAvailable.value = true;

      String url = Utils.baseUrl + Utils.fetchProfile;
      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      var responseData = response.responseData;

      logger.i(responseData);

      if (responseData is Map<String, dynamic>) {
        final parsed = UsersProfileResponse.fromJson(responseData);

        profileResponse.value = parsed.data; // 👈 yaha set hoga
        logger.i("✅ Username: ${profileResponse.value?.username}");
        debugPrint("Followers: ${profileResponse.value?.stats?.followers}");
      } else {
        // Get.snackbar("Error", "Unexpected response format");
        logger.e("Error:" "Unexpected response format");
      }
    } catch (e) {
      logger.e("Exception: $e");
      // Get.snackbar("Error", "An unexpected error occurred.");
      logger.e("Error:" "An unexpected error occurred.");
    } finally {
      isProfileDetailsAvailable.value = false;
    }
  }

  /// ✅ NEW METHOD: Update avatar in memory after upload
  void updateAvatar(String newAvatarUrl) {
    if (profileResponse.value != null) {
      profileResponse.value = profileResponse.value!.copyWith(
        avatar: newAvatarUrl,
      );
      profileResponse.refresh(); // 🔁 Trigger UI update

      logger.i("🖼️ Avatar updated locally: $newAvatarUrl");
    } else {
      logger.w("⚠️ Tried to update avatar but profile is null.");
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchProfileDetails();
  }
}

/////////////USER PROFILE///////////////////////////////////
class UserProfileController2 extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  Rx<UsersProfile2?> profileResponse = Rx<UsersProfile2?>(null);
  var isProfileDetailsAvailable = false.obs;
  String currentUserId = '';

  Future<void> fetchProfileDetails(String userId) async {
    await preferencesHelper.init();

    try {
      isProfileDetailsAvailable.value = true;
      currentUserId = userId;

      // String url = '${Utils.baseUrl}${Utils.fetchProfile}?userId=$userId';

      final url = Utils.baseUrl + Utils.userprofile(userId);

      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      var responseData = response.responseData;

      logger.i(responseData);

      if (responseData is Map<String, dynamic>) {
        final parsed = UsersProfileResponse2.fromJson(responseData);
        profileResponse.value = parsed.data;

        logger.i("✅ User Profile Loaded: ${profileResponse.value?.username}");
        debugPrint("Followers: ${profileResponse.value?.stats?.followers}");
      } else {
        Get.snackbar("Error", "Unexpected response format");
      }
    } catch (e) {
      logger.e("Exception: $e");
      Get.snackbar("Error", "An unexpected error occurred.");
    } finally {
      isProfileDetailsAvailable.value = false;
    }
  }

  void refreshProfile() {
    if (currentUserId.isNotEmpty) {
      fetchProfileDetails(currentUserId);
    }
  }

  @override
  void onInit() {
    super.onInit();
    // Yahan par directly fetch nahi karenge, userId pass hone ka wait karenge
  }
}



// class FetchProfileController extends GetxController {
//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final Logger logger = Logger();
//   Rx<UserProfile?> profileResponse = Rx<UserProfile?>(null);
//   var isProfileDetailsAvailable = false.obs;

//   Future<void> fetchProfileDetails() async {
//     await preferencesHelper.init();

//     try {
//       isProfileDetailsAvailable.value = true;

//       String url = Utils.baseUrl + Utils.fetchProfile;
//       final response = await NetworkCaller().getRequest(
//         url,
//         token: preferencesHelper.getString('userToken'),
//       );

//       var responseData = response.responseData;

//       logger.i(responseData);

//       if (responseData is Map<String, dynamic>) {
//         profileResponse.value = UserProfile.fromJson(responseData);
//         logger.i("${profileResponse.value?.username}");
//         debugPrint("+++++++++++++++++++++++++++++++✅ Club ID: ${profileResponse.value?.userInterests.isEmpty}");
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
//     fetchProfileDetails();
//   }
// }