import 'package:get/get.dart';

class ChangeProfileController extends GetxController {
  RxInt currentIndex = 0.obs;

  void updateIndex(int index) {
    currentIndex.value = index;
  }

  @override
  void onClose() {
    currentIndex.value = 0;
    super.onClose();
  }
}

class ChangeuserProfileController extends GetxController {
  RxInt currentIndex = 0.obs;

  void updateIndex(int index) {
    currentIndex.value = index;
  }
}
