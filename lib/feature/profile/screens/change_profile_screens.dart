import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/profile/controller/change_profile_controller.dart';
import 'package:stress_rant/feature/profile/screens/about_screen.dart';
import 'package:stress_rant/feature/profile/screens/account_details.dart';
import 'package:stress_rant/feature/profile/screens/add.dart';
import 'package:stress_rant/feature/profile/screens/contact_us.dart';
import 'package:stress_rant/feature/profile/screens/edit_profile.dart';
import 'package:stress_rant/feature/profile/screens/help_screen.dart';
import 'package:stress_rant/feature/profile/screens/my_active.dart';
import 'package:stress_rant/feature/profile/screens/profile_followers.dart';
import 'package:stress_rant/feature/profile/screens/profile_screen.dart';
import 'package:stress_rant/feature/profile/screens/setting_screen.dart';

import 'package:stress_rant/feature/profile/screens/user_profile.dart';

class ChangeuserProfileScreens extends StatelessWidget {
  final String userId;
  ChangeuserProfileScreens({super.key, required this.userId});

  final controller = Get.put(ChangeuserProfileController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.currentIndex.value == 0) {
        return UserProfileScreen(userId: userId);
      } else {
        return UserProfileScreen(userId: userId);
      }
    });
  }
}

class ChangeProfileScreens extends StatelessWidget {
  ChangeProfileScreens({super.key});

  final controller = Get.find<ChangeProfileController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.currentIndex.value == 0) {
        return ProfileScreen();
      } else if (controller.currentIndex.value == 1) {
        return ProfileFollowers();
      } else if (controller.currentIndex.value == 2) {
        return SettingScreen();
      } else if (controller.currentIndex.value == 3) {
        return AccountDetails();
      } else if (controller.currentIndex.value == 4) {
        return AboutScreen();
      } else if (controller.currentIndex.value == 5) {
        return HelpScreen();
      } else if (controller.currentIndex.value == 6) {
        return ContactUs();
      } else if (controller.currentIndex.value == 7) {
        return EditProfile();
      } else if (controller.currentIndex.value == 8) {
        return MyActivityScreen();
      } else if (controller.currentIndex.value == 9) {
        return JoySelectionScreen();
      } else if (controller.currentIndex.value == 10) {
        return StressorsSelectionScreen();
      }

      {
        return ProfileScreen();
      }
    });
  }
}
