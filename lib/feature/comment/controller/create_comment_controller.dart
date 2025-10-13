import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import '../../home/model/post_response.dart';

class CommentController extends GetxController {
  final Logger logger = Logger();
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  TextEditingController commentController = TextEditingController();
  RxString activeReplyCommentId = ''.obs; // Track reply comment ID

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }

  void clearReplyState() {
    activeReplyCommentId.value = '';
    commentController.clear();
  }

  Future<void> createComment({required String postId}) async {
    if (activeReplyCommentId.value.isNotEmpty) return;

    isLoading.value = true;
    errorMessage.value = '';

    final url = "${Utils.baseUrl}/post/comment/create";
    logger.i("Creating comment for post: $postId at $url");

    try {
      final response = await NetworkCaller().postRequest(
        url,
        body: {
          'postId': postId,
          'content': commentController.text.trim(),
        },
        token: preferencesHelper.getString('userToken'),
      );

      if (response.isSuccess) {
        commentController.clear();
        logger.i("Comment created successfully");
      } else {
        errorMessage.value = response.responseData['message'] ?? 'Failed to create comment';
      }
    } catch (e, stacktrace) {
      errorMessage.value = "Exception: $e";
      logger.e("Exception occurred while creating comment", error: e, stackTrace: stacktrace);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createReply({required String postId, required String parentCommentId, required String content}) async {
    isLoading.value = true;
    errorMessage.value = '';

    final url = "${Utils.baseUrl}/post/comment/create";
    logger.i("Creating reply for comment: $parentCommentId on post: $postId at $url");

    try {
      final response = await NetworkCaller().postRequest(
        url,
        body: {
          'postId': postId,
          'content': content.trim(),
          'parentCommentId': parentCommentId,
        },
        token: preferencesHelper.getString('userToken'),
      );

      if (response.isSuccess) {
        clearReplyState();
        logger.i("Reply created successfully");
      } else {
        errorMessage.value = response.responseData['message'] ?? 'Failed to create reply';
      }
    } catch (e, stacktrace) {
      errorMessage.value = "Exception: $e";
      logger.e("Exception occurred while creating reply", error: e, stackTrace: stacktrace);
    } finally {
      isLoading.value = false;
    }
  }
}