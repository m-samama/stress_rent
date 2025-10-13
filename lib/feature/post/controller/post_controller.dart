import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/feature/auth/controller/stressor_icon_controller.dart';
import 'package:stress_rant/feature/explore/controller/fetch_category_controller.dart';
import 'package:stress_rant/feature/home/model/post_response.dart';

import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';

class PostController extends GetxController {
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  
  // ⬇️ Ab yahan FetchCategoryController ki jagah StressorIconControllerdrop use karo
  final stressorController = Get.put(StressorIconControllerdrop());

  var isLoading = false.obs;
  var isLoadingReply = false.obs;
  final Logger logger = Logger();

  final TextEditingController title = TextEditingController();
  final TextEditingController description = TextEditingController();

  Future<void> postStressContent() async {
    await preferencesHelper.init();
    isLoading.value = true;

    Map<String, dynamic> body = {
      "title": title.text.trim().isEmpty ? null : title.text.trim(),
      "content": description.text.trim(),
     "stressor_id": stressorController.selectedStressorId.value.isEmpty
    ? null
    : stressorController.selectedStressorId.value,

      "image_url": "https://example.com/stress-image.jpg",
      "type": "STRESS",
    };

    try {
      String url = Utils.baseUrl + Utils.postStress;

      final response = await NetworkCaller().postRequest(
        url,
        body: body,
        token: preferencesHelper.getString("userToken"),
      );

      if (response.statusCode == 201) {
        final postRes = CreatePostResponse.fromJson(response.responseData);

        Get.snackbar("✅ Success", postRes.message ?? "Post created!",
            colorText: AppColors.whiteColor);

        logger.i("📌 Post ID: ${postRes.data?.postId}");
      } else {
        Get.snackbar(
          "❌ Failed",
          response.responseData['message'] ?? "Something went wrong",
        );
        logger.w(response.responseData);
      }
    } catch (e) {
      debugPrint("❌ Error: $e");
      logger.e(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    title.clear();
    description.clear();
    super.onClose();
  }
}


// class PostController extends GetxController {
//   SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final fetchController = Get.put(FetchCategoryController());

//   var isLoading = false.obs;
//   var isLoadingReply = false.obs;
//   final Logger logger = Logger();

//   final TextEditingController title = TextEditingController();
//   final TextEditingController description = TextEditingController();
//   Future<void> postStressContent() async {
//     await preferencesHelper.init();
//     isLoading.value = true;

//     // Map<String, dynamic> body = {
//     //   "content": description.text.trim(),
//     //   "stressor_id": fetchController.selectedStressorId.value,
//     //   "image_url":
//     //       "https://example.com/stress-image.jpg", // later dynamic kar sakte ho
//     //   "type": "STRESS"
//     // };

//     Map<String, dynamic> body = {
//       "title": title.text.trim().isEmpty ? null : title.text.trim(),
//       "content": description.text.trim(),
//       "stressor_id": fetchController.selectedStressorId.value,
//       "image_url": "https://example.com/stress-image.jpg",
//       "type": "STRESS",
//     };

//     try {
//       String url = Utils.baseUrl + Utils.postStress;

//       final response = await NetworkCaller().postRequest(
//         url,
//         body: body,
//         token: preferencesHelper.getString("userToken"),
//       );

//       if (response.statusCode == 201) {
//         final postRes = CreatePostResponse.fromJson(response.responseData);

//         Get.snackbar("✅ Success", postRes.message ?? "Post created!",
//             // backgroundColor: Color(),
//             colorText: AppColors.whiteColor);

//         logger.i("📌 Post ID: ${postRes.data?.postId}");
//       } else {
//         Get.snackbar(
//           "❌ Failed",
//           response.responseData['message'] ?? "Something went wrong",
//           // backgroundColor: Colors.red,
//           // colorText: Colors.white,
//         );
//         logger.w(response.responseData);
//       }
//     } catch (e) {
//       debugPrint("❌ Error: $e");
//       logger.e(e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   //   Future<void> postStressContent() async{
//   //   preferencesHelper.init();
//   //   isLoading.value = true;
//   //   final Logger logger = Logger();

//   //   Map<String, dynamic> inputClubData = {
//   //     "title": title.text.trim(),
//   //     "description": description.text.trim(),
//   //     "stressorId": fetchController.selectedStressorId.value,
//   //   };

//   //   try{
//   //     await preferencesHelper.init();
//   //     String url = Utils.baseUrl + Utils.postStress;
//   //     final response = await NetworkCaller().postRequest(
//   //       url,
//   //       body: inputClubData,
//   //       token: preferencesHelper.getString('userToken'),
//   //     );

//   //     if (response.statusCode == 201) {
//   //       Get.snackbar(
//   //         "Success",
//   //         "Successfully Club created.",
//   //       );

//   //       logger.i(response.responseData);

//   //       var json = response.responseData;

//   //     } else {
//   //       Get.snackbar(
//   //         "Failed",
//   //         response.errorMessage,
//   //       );
//   //       logger.w(response.responseData);
//   //     }

//   //   }catch (e) {
//   //     debugPrint("Error: $e");
//   //     logger.e(e.toString());
//   //   } finally {
//   //     isLoading.value = false;
//   //   }
//   // }

//   @override
//   void onClose() {
//     title.clear();
//     description.clear();
//     super.onClose();
//   }
// }
