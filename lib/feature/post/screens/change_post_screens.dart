import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/post/controller/change_post_controller.dart';
import 'package:stress_rant/feature/post/screens/post_screen.dart';

class ChangePostScreens extends StatelessWidget {
  ChangePostScreens({super.key});

  final controller = Get.find<ChangePostController>();

  @override
  Widget build(BuildContext context) {
    return Obx((){
      if(controller.currentIndex.value == 0){
        return PostScreen();
      }else{
        return PostScreen();
      }
    });
  }
}
