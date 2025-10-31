import 'package:get/get.dart';

class ChangeHomeController extends GetxController {
  RxInt currentIndex = 0.obs;
  RxString selectedUserId = ''.obs;

  void updateIndex(int index) {
    currentIndex.value = index;
  }

  void openUserProfile(String userId) {
    selectedUserId.value = userId;
    currentIndex.value = 4;
  }
}

class ChangeSearchController extends GetxController {
  RxInt currentIndex = 0.obs;

  void updateIndex(int index) {
    currentIndex.value = index;
  }
}
