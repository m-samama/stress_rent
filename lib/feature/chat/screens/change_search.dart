import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
import 'package:stress_rant/feature/home/screens/serach.dart';


class ChangeSearchScreens extends StatelessWidget {
  ChangeSearchScreens({super.key});

  final controller = Get.find<ChangeSearchController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.currentIndex.value == 0) {
        return SearchScreen();
      } else {
        return SearchScreen();
      }
    });
  }
}
