import 'package:flutter/material.dart';
import 'package:stress_rant/feature/explore/screens/explore_screen.dart';
import 'package:stress_rant/feature/home/screens/comment_detail_screen.dart';
import 'package:stress_rant/feature/home/screens/home_screen.dart';
import 'package:stress_rant/feature/home/screens/serach.dart';
import 'package:stress_rant/feature/profile/screens/user_profile.dart';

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
        return ExploreScreen(); // optional if you have one
      } else if (controller.currentIndex.value == 4) {
        return UserProfileScreen(userId: controller.selectedUserId.value);
      } else {
        return HomeScreen();
      }
    });
  }
}

