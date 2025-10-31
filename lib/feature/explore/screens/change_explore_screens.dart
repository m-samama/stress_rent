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
      switch (controller.currentIndex.value) {
        case 0:
          return ExploreScreen();
        case 1:
          return SearchScreen();
        case 2:
          return ExploreDetailScreen();
        default:
          return ExploreScreen();
      }
    });
  }
}



