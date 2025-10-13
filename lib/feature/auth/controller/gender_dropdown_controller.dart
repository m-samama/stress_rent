import 'package:get/get.dart';

class IconStyleDropdownController extends GetxController {
  var selectedGender = "Select".obs;

  void updateGender(String gender) {
    selectedGender.value = gender;
  }
}