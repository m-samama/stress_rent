import 'dart:convert';
import 'dart:io';
import 'package:dash_chat_2/dash_chat_2.dart' hide MediaType;
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';
import '../model/profile_edit_modal.dart';
import 'fetch_profile_controller.dart';
import 'package:http_parser/http_parser.dart'; // ✅ Correct import
import 'package:http/http.dart' as http;

/// =============================================================
///  UPDATE STRESS CONTROLLER (Update username, bio, post, etc.)
/// =============================================================
class UpdateStressController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  var isLoading = false.obs;

  // Text controllers
  final TextEditingController username = TextEditingController();
  final TextEditingController postController = TextEditingController();
  final TextEditingController bio = TextEditingController();
  final TextEditingController avatar = TextEditingController();

  Future<void> updateStressIconStyle() async {
    await preferencesHelper.init();
    isLoading.value = true;

    Map<String, dynamic> body = {
      "username": username.text.trim(),
      "latest_post": postController.text.trim(),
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

        // 🔄 Refresh profile data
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

/// =============================================================
/// 🖼️ UPLOAD AVATAR CONTROLLER (Upload profile picture)

class UploadAvatarController extends GetxController {
  var isUploading = false.obs;
  var avatarUrl = ''.obs;

  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  Future<void> uploadAvatar(File imageFile) async {
    await preferencesHelper.init();

    try {
      isUploading(true);

      final token = preferencesHelper.getString('userToken');
      if (token == null || token.isEmpty) {
        Get.snackbar('Error', 'User not authenticated!');
        return;
      }

      final url = Uri.parse(Utils.baseUrl + Utils.updateprofilepicture);
      logger.i("🌍 Uploading to: $url");

      // 🧾 Prepare multipart request
      var request = http.MultipartRequest('POST', url);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept'] =
          'application/json'; // ✅ helps with JSON parsing

      request.files.add(
        await http.MultipartFile.fromPath(
          'avatar',
          imageFile.path,
          contentType: MediaType('image', 'jpeg'),
        ),
      );

      // 🚀 Send request
      var streamedResponse = await request.send();
      var resBody = await http.Response.fromStream(streamedResponse);

      logger.i("📥 Upload Response: ${resBody.statusCode} - ${resBody.body}");

      if (resBody.statusCode == 200) {
        var data = jsonDecode(resBody.body);
        logger.i("📦 Parsed JSON: $data");

        // ✅ Handle both possible response structures
        String? uploadedUrl;

        if (data['data'] != null && data['data']['avatar_url'] != null) {
          uploadedUrl = data['data']['avatar_url'];
        } else if (data['avatar'] != null) {
          uploadedUrl = data['avatar']; // fallback if avatar_url missing
        }

        if (uploadedUrl != null && uploadedUrl.isNotEmpty) {
          avatarUrl.value = uploadedUrl;
          logger.i("✅ Avatar uploaded: $uploadedUrl");

          // 🔄 Update in FetchProfileController if registered
          if (Get.isRegistered<FetchProfileController>()) {
            final fetchCtrl = Get.find<FetchProfileController>();
            fetchCtrl.updateAvatar(uploadedUrl);

            // Optional: Refresh profile
            await fetchCtrl.fetchProfileDetails();
          }

          Get.snackbar('Success', 'Profile picture updated successfully!');
        } else {
          logger.e("⚠️ Invalid response format or missing avatar URL");
          Get.snackbar('Error', 'Invalid response format from server.');
        }
      } else {
        logger.e("❌ Upload failed: ${resBody.body}");
        Get.snackbar('Error', 'Upload failed (${resBody.statusCode})');
      }
    } on SocketException catch (e) {
      logger.e("📡 Network Error: $e");
      Get.snackbar('Network Error', 'Could not connect to server.');
    } catch (e, st) {
      logger.e("🔥 Exception during upload: $e\n$st");
      Get.snackbar('Error', e.toString());
    } finally {
      isUploading(false);
    }
  }
}


// class UploadAvatarController extends GetxController {
//   var isUploading = false.obs;
//   var avatarUrl = ''.obs;

//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final Logger logger = Logger();

//   Future<void> uploadAvatar(File imageFile) async {
//     await preferencesHelper.init();

//     try {
//       isUploading(true);

//       final token = preferencesHelper.getString('userToken');
//       if (token == null || token.isEmpty) {
//         Get.snackbar('Error', 'User not authenticated!');
//         return;
//       }

//       final url = Uri.parse(Utils.baseUrl + Utils.updateprofilepicture);
//       logger.i("🌍 Uploading to: $url");

//       // 🧾 Prepare multipart request
//       var request = http.MultipartRequest('POST', url);
//       request.headers['Authorization'] = 'Bearer $token';
//       request.headers['Accept'] = 'application/json'; // ✅ helps with JSON parsing

//       request.files.add(
//         await http.MultipartFile.fromPath(
//           'avatar',
//           imageFile.path,
//           // optional: explicitly specify content type for image
//           contentType: MediaType('image', 'jpeg'),
//         ),
//       );

//       // 🚀 Send request
//       var streamedResponse = await request.send();
//       var resBody = await http.Response.fromStream(streamedResponse);

//       logger.i("📥 Upload Response: ${resBody.statusCode} - ${resBody.body}");

//       if (resBody.statusCode == 200) {
//         var data = jsonDecode(resBody.body);
//         final parsed = UploadAvatarResponse.fromJson(data);

//         if (parsed.data?.avatarUrl != null) {
//           avatarUrl.value = parsed.data!.avatarUrl!;
//           logger.i("✅ Avatar uploaded: ${avatarUrl.value}");

//           // 🔄 Update FetchProfileController avatar instantly
//           if (Get.isRegistered<FetchProfileController>()) {
//             final fetchCtrl = Get.find<FetchProfileController>();
//             fetchCtrl.updateAvatar(avatarUrl.value);

//             // ✅ Also refresh profile from server (optional)
//             await fetchCtrl.fetchProfileDetails();
//           }

//           Get.snackbar('Success', 'Profile picture updated successfully!');
//         } else {
//           Get.snackbar('Error', 'Invalid response from server.');
//         }
//       } else {
//         logger.e("❌ Upload failed: ${resBody.body}");
//         Get.snackbar('Error', 'Upload failed (${resBody.statusCode})');
//       }
//     } on SocketException catch (e) {
//       logger.e("📡 Network Error: $e");
//       Get.snackbar('Network Error', 'Could not connect to server.');
//     } catch (e) {
//       logger.e("🔥 Exception during upload: $e");
//       Get.snackbar('Error', e.toString());
//     } finally {
//       isUploading(false);
//     }
//   }
// }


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