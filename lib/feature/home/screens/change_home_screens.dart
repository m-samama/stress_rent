import 'package:flutter/material.dart';
import 'package:stress_rant/feature/home/screens/comment_detail_screen.dart';
import 'package:stress_rant/feature/home/screens/home_screen.dart';

import '../controller/change_home_controller.dart';
import 'package:get/get.dart';

class ChangeHomeScreens extends StatelessWidget {
  ChangeHomeScreens({super.key});

  final controller = Get.find<ChangeHomeController>();

  @override
  Widget build(BuildContext context) {
    return Obx((){
      if(controller.currentIndex.value == 0){
        return HomeScreen();
      }else if(controller.currentIndex.value == 1){
        return CommentDetailScreen();
      }else{
        return HomeScreen();
      }
    });
  }
}
