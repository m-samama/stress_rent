// import 'package:get/get.dart';

// class ChangeExploreController extends GetxController{
//   RxInt currentIndex = 0.obs;

//   var selectedTitle = "Mysteries".obs;

//   void updateIndex(int index) {
//     currentIndex.value = index;
//   }
// }

import 'package:get/get.dart';

class ChangeExploreController extends GetxController {
  RxInt currentIndex = 0.obs;
  var selectedTitle = "Mysteries".obs;
  var selectedStressorId = "".obs; // ✅ Add this line
 var selectedCommentsId = "".obs; 


  void updateIndex(int index) {
    currentIndex.value = index;
  }
}
