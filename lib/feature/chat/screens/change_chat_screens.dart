import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/chat/controller/change_chat_controller.dart';
import 'package:stress_rant/feature/chat/screens/chat_screen.dart';

class ChangeChatScreens extends StatelessWidget {
  ChangeChatScreens({super.key});

  final controller = Get.find<ChangeChatController>();

  @override
  Widget build(BuildContext context) {
    return Obx((){
      if(controller.currentIndex.value == 0){
        return ChatScreen();
      }else{
        return ChatScreen();
      }
    });
  }
}
