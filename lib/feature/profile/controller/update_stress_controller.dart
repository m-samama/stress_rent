import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';
import '../model/profile_edit_modal.dart';
import 'fetch_profile_controller.dart';
import 'package:http_parser/http_parser.dart'; // Correct import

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

    logger.i(" Payload Sending: $body");

    try {
      String url = Utils.baseUrl + Utils.updateprofile;

      final response = await NetworkCaller().putRequest(
        url,
        body: body,
        token: preferencesHelper.getString('userToken'),
      );

      if (response.statusCode == 200) {
        final res = UpdateProfileResponse.fromJson(response.responseData);

        logger.i(" API Success: ${response.responseData}");
        Get.snackbar("Success", res.message);

        //  Refresh profile data
        final fetchProfile = Get.find<FetchProfileController>();
        await fetchProfile.fetchProfileDetails();
      } else {
        logger.w(" API Failed: ${response.errorMessage}");
        Get.snackbar("Failed", response.errorMessage);
      }
    } catch (e) {
      logger.e(" Exception: $e");
      Get.snackbar("Error", "Something went wrong!");
    } finally {
      isLoading.value = false;
    }
  }
}

/// =============================================================
///  UPLOAD AVATAR CONTROLLER (Upload profile picture)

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
        if (Get.context != null && !Get.isSnackbarOpen) {
          Get.snackbar('Error', 'User not authenticated!');
        }
        return;
      }

      final url = Uri.parse(Utils.baseUrl + Utils.updateprofilepicture);
      logger.i("Uploading avatar to: $url");

      // Multipart request
      var request = http.MultipartRequest('POST', url);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept'] = 'application/json';

      request.files.add(
        await http.MultipartFile.fromPath(
          'avatar',
          imageFile.path,
          contentType: MediaType('image', 'jpeg'),
        ),
      );

      var streamedResponse = await request.send();
      var resBody = await http.Response.fromStream(streamedResponse);
      logger.i("Response: ${resBody.statusCode} - ${resBody.body}");

      if (resBody.statusCode == 200) {
        var data = jsonDecode(resBody.body);
        String? uploadedUrl;

        if (data['data'] != null && data['data']['avatar_url'] != null) {
          uploadedUrl = data['data']['avatar_url'];
        } else if (data['avatar'] != null) {
          uploadedUrl = data['avatar'];
        }

        if (uploadedUrl != null && uploadedUrl.isNotEmpty) {
          avatarUrl.value = uploadedUrl;
          logger.i("Avatar uploaded: $uploadedUrl");

          //  Update in FetchProfileController safely
          if (Get.isRegistered<FetchProfileController>()) {
            final fetchCtrl = Get.find<FetchProfileController>();
            fetchCtrl.updateAvatar(uploadedUrl);

            Future.delayed(const Duration(milliseconds: 300), () async {
              if (Get.isRegistered<FetchProfileController>()) {
                await fetchCtrl.fetchProfileDetails();
              }
            });
          }

          // Safe snackbar
          if (Get.context != null && !Get.isSnackbarOpen) {
            Get.snackbar(
              'Success',
              'Profile picture updated successfully!',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green.shade600,
              colorText: Colors.white,
              duration: const Duration(seconds: 2),
            );
          }
        } else {
          if (Get.context != null && !Get.isSnackbarOpen) {
            // Get.snackbar('Error', 'Invalid response format from server.');
             logger.e("Error" "Invalid response format from server");
          }
        }
      } else {
        if (Get.context != null && !Get.isSnackbarOpen) {
          Get.snackbar('Error', 'Upload failed (${resBody.statusCode})');
        }
      }
    } on SocketException {
      if (Get.context != null && !Get.isSnackbarOpen) {
        Get.snackbar('Network Error', 'Could not connect to server.');
      }
    } catch (e, st) {
      logger.e("Exception: $e\n$st");
      if (Get.context != null && !Get.isSnackbarOpen) {
        Get.snackbar('Error', e.toString());
      }
    } finally {
      if (isUploading.value) isUploading(false);
    }
  }

  @override
  void onClose() {
    isUploading(false);
    super.onClose();
  }
}

class UploadCoverController extends GetxController {
  var isUploading = false.obs;
  var coverUrl = ''.obs;

  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  Future<void> uploadCover(File imageFile) async {
    await preferencesHelper.init();

    try {
      isUploading(true);

      final token = preferencesHelper.getString('userToken');
      if (token == null || token.isEmpty) {
        if (Get.context != null && !Get.isSnackbarOpen) {
          Get.snackbar('Error', 'User not authenticated!');
        }
        return;
      }

      final url = Uri.parse(Utils.baseUrl + Utils.uploadCoverImage);
      logger.i(" Uploading cover to: $url");

      var request = http.MultipartRequest('POST', url);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept'] = 'application/json';

      request.files.add(
        await http.MultipartFile.fromPath(
          'cover_image',
          imageFile.path,
          contentType: MediaType('image', 'jpeg'),
        ),
      );

      var streamedResponse = await request.send();
      var resBody = await http.Response.fromStream(streamedResponse);
      logger.i("Response: ${resBody.statusCode} - ${resBody.body}");

      if (resBody.statusCode == 200) {
        var data = jsonDecode(resBody.body);
        String? uploadedUrl;

        if (data['data'] != null && data['data']['cover_url'] != null) {
          uploadedUrl = data['data']['cover_url'];
        }

        if (uploadedUrl != null && uploadedUrl.isNotEmpty) {
          coverUrl.value = uploadedUrl;
          logger.i(" Cover uploaded: $uploadedUrl");

          if (Get.isRegistered<FetchProfileController>()) {
            final fetchCtrl = Get.find<FetchProfileController>();

            if (fetchCtrl.profileResponse.value != null) {
              final oldProfile = fetchCtrl.profileResponse.value!;
              fetchCtrl.profileResponse.value =
                  oldProfile.copyWith(cover: uploadedUrl);
              fetchCtrl.profileResponse.refresh();
            }

            Future.delayed(const Duration(milliseconds: 300), () async {
              if (Get.isRegistered<FetchProfileController>()) {
                await fetchCtrl.fetchProfileDetails();
              }
            });
          }

          if (Get.context != null && !Get.isSnackbarOpen) {
            Get.snackbar(
              'Success',
              'Cover image uploaded successfully!',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green.shade600,
              colorText: Colors.white,
              duration: const Duration(seconds: 2),
            );
          }
        } else {
          if (Get.context != null && !Get.isSnackbarOpen) {
            Get.snackbar('Error', 'Invalid response from server.');
          }
        }
      } else {
        if (Get.context != null && !Get.isSnackbarOpen) {
          Get.snackbar('Error', 'Upload failed (${resBody.statusCode})');
        }
      }
    } on SocketException {
      if (Get.context != null && !Get.isSnackbarOpen) {
        Get.snackbar('Network Error', 'Could not connect to server.');
      }
    } catch (e) {
      logger.e(" Exception: $e");
      if (Get.context != null && !Get.isSnackbarOpen) {
        Get.snackbar('Error', e.toString());
      }
    } finally {
      if (isUploading.value) isUploading(false);
    }
  }

  @override
  void onClose() {
    isUploading(false);
    super.onClose();
  }
}
