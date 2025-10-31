import 'package:flutter/material.dart';
import 'package:stress_rant/feature/home/screens/comment_detail_screen.dart';
import 'package:stress_rant/feature/home/screens/home_screen.dart';
import 'package:stress_rant/feature/home/screens/serach.dart';

import '../controller/change_home_controller.dart';
import 'package:get/get.dart';

class ChangeHomeScreens extends StatelessWidget {
  ChangeHomeScreens({super.key});

  final controller = Get.find<ChangeHomeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.currentIndex.value == 0) {
        return HomeScreen();
      } else if (controller.currentIndex.value == 1) {
        return SearchScreen();
      } else if (controller.currentIndex.value == 2) {
        return CommentDetailScreen();
     } else if (controller.currentIndex.value == 3) {
        return HomeScreen();
      }
      else{
        return HomeScreen();
      }
    });
  }
}


// class ChangeHomeScreens extends StatelessWidget {
//   ChangeHomeScreens({super.key});

//   final controller = Get.find<ChangeHomeController>();

//   @override
//   Widget build(BuildContext context) {
//     return Obx((){
//       if(controller.currentIndex.value == 0){
//         return HomeScreen();
//       }else if(controller.currentIndex.value == 1){
//         return CommentDetailScreen();
//       }else{
//         return HomeScreen();
//       }
//     });
//   }
// }
