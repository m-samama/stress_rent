import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/io.dart';

import '../../../core/helper/sheared_prefarences_helper.dart';

class DataController extends GetxController {
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  IOWebSocketChannel? _channel;
  @override
  void onInit() {
    super.onInit();
    connect();
  }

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
}