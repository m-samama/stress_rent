import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../auth/controller/stressor_icon_controller.dart';
import 'fetch_profile_controller.dart';

class BarController extends GetxController {
  final fetchIcons = Get.put(StressorIconController());
  final fetchProfile = Get.put(FetchProfileController());

  var selectedIndex = 0.obs;
  var selectedStickerPath = 'https://stress-rent.vercel.app/uploads/1746176177070-image%2053.png'.obs;

  void selectBar(int index) {
    final icons = fetchIcons.profileResponse.value?.stressorIcons;

    if (icons != null && index < icons.length) {
      final url = icons[index].stressorUrl;

      selectedIndex.value = index;
      selectedStickerPath.value = url.isNotEmpty == true
          ? url
          : 'https://stress-rent.vercel.app/uploads/1746176177070-image%2053.png'; //* Use a default fallback image
    }
  }

  void selectedIcon(){
    //* Profile icon change
    final icons = fetchIcons.profileResponse.value?.stressorIcons;
    final iconUrl = fetchProfile.profileResponse.value?.avatar;
    // final iconUrl = fetchProfile.profileResponse.value?.iconStyle;


    debugPrint("++++++++++++++++++++++++++++++++++++++++$iconUrl");
    debugPrint("++++++++++++++++++++++++++++++++++++++++$icons");

    if (iconUrl != null && icons != null) {
      final index = icons.indexWhere((e) => e.stressorUrl == iconUrl);

      if (index != -1) {
        selectedIndex.value = index;
        selectedStickerPath.value = icons[index].stressorUrl;
      }
    }
    //* Profile icon change
  }

  @override
  void onReady() {
    super.onReady();
    selectedIcon();
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    selectedIcon();
  }
}