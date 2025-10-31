import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/explore/controller/change_explore_controller.dart';
import 'package:stress_rant/feature/explore/screens/explore_detail_screen.dart';
import 'package:stress_rant/feature/explore/screens/explore_screen.dart';
import 'package:stress_rant/feature/home/screens/serach.dart';

class ChangeExploreScreens extends StatelessWidget {
  ChangeExploreScreens({super.key});

  final controller = Get.find<ChangeExploreController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.currentIndex.value == 0) {
        return ExploreScreen();
      } else if (controller.currentIndex.value == 1) {
        return SearchScreen();
      } else if (controller.currentIndex.value == 2) {
        return ExploreDetailScreen();
      } else {
        return ExploreScreen();
      }
    });
  }
}



// class ChangeExploreScreens extends StatelessWidget {
//   ChangeExploreScreens({super.key});

//   final controller = Get.find<ChangeExploreController>();
//   final selectedTitle = "".obs;

//   @override
//   Widget build(BuildContext context) {
//     return Obx((){
//       if(controller.currentIndex.value == 0){
//         return ExploreScreen();
//       }else if(controller.currentIndex.value == 1){
//         return ExploreDetailScreen();
//       }else{
//         return ExploreScreen();
//       }
//     });
//   }
// }
