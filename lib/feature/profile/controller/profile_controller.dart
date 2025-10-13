import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/controller/gender_dropdown_controller.dart';

class ProfileController extends GetxController with GetTickerProviderStateMixin {
  var isFollowing = false.obs;
  late TabController tabController;
  final iconStyleDropdownController = Get.put(IconStyleDropdownController());

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
  }

  void toggleFollow() {
    isFollowing.value = !isFollowing.value;
  }

  void updateTabIndex(index){
    tabController.index = index;
  }

  // String selectedIcon(){
  //   switch(iconStyleDropdownController.selectedGender){
  //     case 1:
  //   }
  // }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
