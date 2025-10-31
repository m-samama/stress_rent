import 'package:get/get.dart';

class ChangeExploreController extends GetxController {
  RxInt currentIndex = 0.obs;
  var selectedTitle = "Mysteries".obs;
  var selectedStressorId = "".obs;
  var selectedCommentsId = "".obs;

  void updateIndex(int index) {
    if (currentIndex.value == index) {
      currentIndex.refresh();
    } else {
      currentIndex.value = index;
    }
  }
}
