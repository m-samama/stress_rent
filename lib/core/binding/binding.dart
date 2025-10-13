import 'package:get/get.dart';
import 'package:stress_rant/feature/bottom_nav/controller/bottom_nav_controller.dart';
import 'package:stress_rant/feature/chat/controller/change_chat_controller.dart';
import 'package:stress_rant/feature/chat/controller/chat_controller.dart';
import 'package:stress_rant/feature/explore/controller/change_explore_controller.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
import 'package:stress_rant/feature/post/controller/change_post_controller.dart';
import 'package:stress_rant/feature/profile/controller/change_profile_controller.dart';
import '../../feature/auth/controller/date_controller.dart';
import '../../feature/auth/controller/gender_dropdown_controller.dart';
import '../../feature/auth/controller/sign_in_controller.dart';
import '../../feature/auth/controller/sign_up_controller.dart';
import '../../feature/auth/controller/stressor_icon_controller.dart';
import '../../feature/profile/controller/profile_bar_controller.dart';
import '../../feature/profile/controller/profile_controller.dart';
import '../../feature/profile/controller/progress_controller.dart';

class AppBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(IconStyleDropdownController());
    Get.put(ChangeProfileController());
    Get.put(ChangeExploreController());
    Get.put(StressorIconController());
    Get.put(ChangeHomeController());
    Get.put(ChangeChatController());
    Get.put(ChangePostController());
    Get.put(BottomNavController());
    Get.put(ProgressController());
    Get.put(ProfileController());
    Get.put(SignUpController());
    Get.put(SignInController());
    Get.put(DateController());
    Get.put(ChatController());
    Get.put(BarController());
    //* Get.put(FetchPostController());
  }
}