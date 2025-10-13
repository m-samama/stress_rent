import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:web_socket_channel/io.dart';
import '../../../core/helper/sheared_prefarences_helper.dart';

class WebSocketService {
  Function(Map<String, dynamic> message)? onMessage;
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  IOWebSocketChannel? _channel;

  Future<void> connect({String? receiverId}) async {
    await preferencesHelper.init();
    String? token = preferencesHelper.getString("userToken");
    debugPrint("======---===>>>>>>token while connecting: $token");

    if (token != null) {
      try {
        _channel = IOWebSocketChannel.connect(
          Uri.parse('ws://10.0.20.15:5011'),
          headers: {"x-token": token},
        );

        _channel!.stream.listen(
              (message) {
            debugPrint("message========>>>>>>: $message");
          },
          onError: (error) {
            debugPrint('WebSocket Error: $error');

            reconnect();
          },
          onDone: () {
            reconnect();
            debugPrint('WebSocket connection closed');
          },
        );
      } catch (e) {
        debugPrint('WebSocket connection failed: $e');

        reconnect();
      }
    } else {
      debugPrint("=========<><-----><>$token null value token");
    }
  }

  void reconnect() {
    if (_channel == null ||
        _channel!.closeCode == null ||
        _channel!.closeCode != 1000) {
      debugPrint("Reconnecting...");

      connect();
    }
  }

  void joinApp() {
    _send({"type": "joinApp"});
  }

  void joinPrivateChat(String user2Id) {
    _send({
      "type": "joinPrivateChat",
      "user2Id": user2Id,
    });
  }

  void sendPrivateMessage(String receiverId, String content) {
    _send({
      "type": "sendPrivateMessage",
      "receiverId": receiverId,
      "content": content,
    });
  }

  void _send(Map<String, dynamic> message)             {
    _channel?.sink.add(jsonEncode(message));
  }

  void close() {
    _channel?.sink.close();
  }
}
