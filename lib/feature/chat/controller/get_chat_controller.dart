// conversations_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/chat/model/chat_model.dart';
import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';

class ConversationController extends GetxController {
  final SharedPreferencesHelper _preferencesHelper = SharedPreferencesHelper();

  RxBool isLoading = false.obs;
  RxList<Conversation> conversations = <Conversation>[].obs;
  RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchConversations();
  }

  Future<void> fetchConversations() async {
    await _preferencesHelper.init();
    String? token = _preferencesHelper.getString('userToken');
    debugPrint("===📡 Token found for conversations: $token");

    if (token == null) {
      errorMessage.value = "Token not found";
      return;
    }

    try {
      isLoading.value = true;
      final response = await NetworkCaller().getRequest(
        '${Utils.baseUrl}/chat/conversations',
        token: token,
      );

      debugPrint("===✅ Conversations API Status: ${response.isSuccess}");

      if (response.isSuccess) {
        final List<dynamic> dataList = response.responseData['data'];
        conversations.value =
            dataList.map((e) => Conversation.fromJson(e)).toList();
        debugPrint(
            "===💬 Total conversations fetched: ${conversations.length}");
      } else {
        errorMessage.value = "Failed: ${response.responseData}";
        debugPrint("===❌ API Failed: ${response.responseData}");
      }
    } catch (e) {
      errorMessage.value = "Error fetching conversations: $e";
      debugPrint("===⚠️ Exception in conversations: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
