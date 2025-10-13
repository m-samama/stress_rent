import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/io.dart';
import 'package:dash_chat_2/dash_chat_2.dart';

import '../../../core/helper/sheared_prefarences_helper.dart';
import '../../../core/network_caller/service/service.dart';
import '../../../core/network_caller/utils/utils.dart';
import '../model/chat_model.dart';

class ChatController extends GetxController {
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  RxBool isLoading = false.obs;
  ScrollController scrollController = ScrollController();
  RxString roomId = "".obs;
  String id = "";
  RxString userId = "".obs;
  late String currentUserId;
  late String friendId;

  ChatUser get user => ChatUser(id: currentUserId);

  final RxList<Message> allMessages = <Message>[].obs;
  final RxBool isTyping = false.obs; //* Track typing status
  final RxBool isUserOnline = false.obs; // New: Track online status of receiver
  Timer? _typingTimer; // Timer for debouncing typing events
  String? _currentReceiverId; // New: Track the current receiver for online status

  IOWebSocketChannel? _channel;

  RxBool isConnected = false.obs;

  @override
  void onInit() {
    super.onInit();
    connect();
    connectAndJoin();
  }

  Future<void> connect() async {
    await preferencesHelper.init();
    String? token = preferencesHelper.getString("userToken");
    debugPrint("======---===>>>>>>token while connecting: $token");
    debugPrint("🔌 Connecting WebSocket with token: $token");


    if (token != null) {
      try {
        _channel = IOWebSocketChannel.connect(
          Uri.parse('ws://10.0.20.15:5011'),
          headers: {"x-token": token},
        );
        isConnected.value = true;

        _channel!.stream.listen(
              (message) {
            debugPrint("message========>>>>>>: $message");
            _handleMessage(message);
          },
          onError: (error) {
            debugPrint('WebSocket Error: $error');
            isConnected.value = false;
            reconnect();
          },
          onDone: () {
            debugPrint('WebSocket connection closed');
            isConnected.value = false;
          },
        );
      } catch (e) {
        debugPrint('WebSocket connection failed: $e');
        isConnected.value = false;
        reconnect();
      }
    } else {
      debugPrint("=========<><-----><>$token null value token");
    }
  }

  void _handleMessage(String message) {
    final decodedMessage = jsonDecode(message);
    final type = decodedMessage['type'];

    switch (type) {
      case 'receivePrivateMessage':
        final msgData = decodedMessage['message'];
        if (msgData != null && msgData is Map<String, dynamic>) {
          try {
            final msg = Message.fromJson(msgData);
            allMessages.add(msg);
            debugPrint("✅ New message added. Total messages: ${allMessages.length}");
          } catch (e) {
            debugPrint("❌ Error parsing message: $e");
          }
        } else {
          debugPrint("❌ Invalid or null message field in response: $msgData");
        }
        break;

      case 'joinApp':
        debugPrint("==================${decodedMessage['message']}");
        break;

      case 'joinSuccess':
        roomId.value = decodedMessage['chatroomId'];
        id = decodedMessage['chatroomId'];
        getMesseages();
        debugPrint("Room=========ID=======${roomId.value} $id");
        break;

      case 'sendPrivateMessage':
        break;

      case 'conversationList':
        break;

      case 'authSuccess':
        String user = decodedMessage['userId'];
        debugPrint("======userid===========$user");
        userId.value = user;
        break;

      case 'typing':
        final senderId = decodedMessage['senderId'];
        final receiverId = decodedMessage['receiverId'];
        if (senderId != userId.value && receiverId == userId.value) {
          isTyping.value = true;
          _resetTypingTimer();
        }
        break;

      case 'userOnline': // New: Handle user online event
        final userId = decodedMessage['userId'];
        if (userId == _currentReceiverId) {
          isUserOnline.value = true;
          debugPrint("User $userId is online");
        }
        break;

      case 'userOffline': // New: Handle user offline event
        final userId = decodedMessage['userId'];
        if (userId == _currentReceiverId) {
          isUserOnline.value = false;
          debugPrint("User $userId is offline");
        }
        break;

      default:
        debugPrint("======Unhandled message type: $type");
    }
  }

  void _resetTypingTimer() {
    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(seconds: 3), () {
      isTyping.value = false;
    });
  }

  Future<void> connectAndJoin() async {
    await connect();
    if (_channel != null) {
      joinApp();
    } else {
      debugPrint("WebSocket connection failed. joinApp() not called.");
    }
  }

  void joinApp() {
    debugPrint("=================api called");

    if (_channel == null) {
      debugPrint("WebSocket channel is null! Cannot send joinApp message.");
      return;
    }

    final data = {"type": "joinApp"};
    final join = jsonEncode(data);
    _channel!.sink.add(join);

    debugPrint("=========sdf========api called");
  }

  void joinPrivateChat(String userId2) {
    if (_channel == null) {
      debugPrint("WebSocket channel is null! Cannot join room message.");
      return;
    }

    _currentReceiverId = userId2; // New: Track receiver ID
    debugPrint("Joining private chat with room: $userId2");
    final joinPrivate = jsonEncode({"type": "joinPrivateChat", "user2Id": userId2});
    _channel!.sink.add(joinPrivate);

    // New: Request online status of the receiver
    final checkStatus = jsonEncode({
      "type": "checkUserStatus",
      "userId": userId2,
    });
    _channel!.sink.add(checkStatus);
  }

  void sendTypingEvent(String receiverId) {
    if (_channel == null) {
      debugPrint("WebSocket channel is null! Cannot send typing message.");
      return;
    }

    final message = jsonEncode({
      "type": "typing",
      "senderId": userId.value,
      "receiverId": receiverId,
    });
    _channel!.sink.add(message);
    debugPrint("Sent typing event to $receiverId");
  }

  void sendPrivateMessage(String receiverId, String content) {
    debugPrint("Sending private message: $content");
    final message = jsonEncode({
      "type": "sendPrivateMessage",
      "senderId": userId.value,
      "receiverId": receiverId,
      "content": content,
    });
    _channel!.sink.add(message);
  }

  void close() {
    _typingTimer?.cancel();
    if (_channel != null) {
      _channel?.sink.close();
      isConnected.value = false;
    }
  }

  void reconnect() {
    if (_channel == null || _channel!.closeCode == null || _channel!.closeCode != 1000) {
      debugPrint("Reconnecting...");
      connect();
    }
  }

  Future<void> getMesseages() async {
    await preferencesHelper.init();
    String? token = preferencesHelper.getString('userToken');

    final data = {"conversationId": id};

    if (token != null) {
      try {
        isLoading.value = true;

        final response = await NetworkCaller().postRequest(
          '${Utils.baseUrl}/chat/get-single-message',
          token: token,
          body: data,
        );
        debugPrint("Room=========ID2=======${roomId.value}");

        if (response.isSuccess) {
          final List<dynamic> resultList = response.responseData;
          allMessages.clear();
          allMessages.addAll(resultList.map((e) => Message.fromJson(e)).toList().reversed);
          debugPrint("=====data=========${allMessages.length}");
        } else {
          debugPrint(
              "======urtl===========${"${Utils.baseUrl}/chat/get-single-message/$roomId"}");
          debugPrint("=============Request failed: ${response.responseData}");
        }
      } catch (e) {
        debugPrint("================Error fetching messages: $e");
      } finally {
        isLoading.value = false;
      }
    } else {
      debugPrint("Token is null");
    }
  }

  @override
  void onClose() {
    _typingTimer?.cancel();
    _channel?.sink.close();
    super.onClose();
  }
}