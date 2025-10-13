import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/profile/controller/fetch_profile_controller.dart';

import 'package:stress_rant/feature/profile/model/profile_edit_modal.dart';

import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';

class UpdateStressController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  var isLoading = false.obs;

  // Text controllers
  final TextEditingController username = TextEditingController();
  final TextEditingController bio = TextEditingController();
  final TextEditingController avatar = TextEditingController();

  Future<void> updateStressIconStyle() async {
    await preferencesHelper.init();
    isLoading.value = true;

    Map<String, dynamic> body = {
      "username": username.text.trim(),
      "bio": bio.text.trim(),
      "avatar": avatar.text.trim(),
    };

    logger.i("📤 Payload Sending: $body");

    try {
      String url = Utils.baseUrl + Utils.updateprofile;

      final response = await NetworkCaller().putRequest(
        url,
        body: body,
        token: preferencesHelper.getString('userToken'),
      );

      if (response.statusCode == 200) {
        final res = UpdateProfileResponse.fromJson(response.responseData);

        logger.i("✅ API Success: ${response.responseData}");
        Get.snackbar("Success", res.message);

        // fetch profile refresh
        final fetchProfile = Get.find<FetchProfileController>();
        await fetchProfile.fetchProfileDetails();
      } else {
        logger.w("❌ API Failed: ${response.errorMessage}");
        Get.snackbar("Failed", response.errorMessage);
      }
    } catch (e) {
      logger.e("🔥 Exception: $e");
      Get.snackbar("Error", "Something went wrong!");
    } finally {
      isLoading.value = false;
    }
  }
}


// class UpdateStressController extends GetxController{
//   SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final fetchController = Get.put(FetchCategoryController());
//   final barController = Get.put(BarController());

//   var isLoading = false.obs;
//   var isLoadingReply = false.obs;
//   final Logger logger = Logger();

//   final TextEditingController title = TextEditingController();
//   final TextEditingController description = TextEditingController();


//   Future<void> updateStressIconStyle() async{
//     preferencesHelper.init();
//     isLoading.value = true;
//     final Logger logger = Logger();

//     Map<String, dynamic> inputClubData = {
//       "iconStyle": barController.selectedStickerPath.value,
//     };

//     try{
//       await preferencesHelper.init();

//       String url = Utils.baseUrl + Utils.updateprofile;

//       final response = await NetworkCaller().patchRequest(
//         url,
//         body: inputClubData,
//         token: preferencesHelper.getString('userToken'),
//       );

//       if (response.statusCode == 200) {
//         logger.i(response.responseData);
//       } else {
//         Get.snackbar(
//           "Failed",
//           response.errorMessage,
//         );
//         logger.w(response.responseData);
//       }

//     }catch (e) {
//       debugPrint("Error: $e");
//       logger.e(e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }