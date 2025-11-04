import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/common_widgets/custom_text.dart';
import 'package:stress_rant/core/components/custom_button.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/profile/controller/change_profile_controller.dart';
import 'package:stress_rant/feature/profile/controller/joy_and_stress_controller.dart';

class JoySelectionScreen extends StatefulWidget {
  const JoySelectionScreen({Key? key}) : super(key: key);

  @override
  State<JoySelectionScreen> createState() => _JoySelectionScreenState();
}

class _JoySelectionScreenState extends State<JoySelectionScreen> {
  final JoySelectionController controller = Get.put(JoySelectionController());
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        titleSpacing: 16,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              "assets/image/stress_rant_home.png",
              width: 136.w,
              height: responsiveHelper.responsiveHeight(),
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final filtered = controller.allInterests
            .where((item) => item.name
                .toLowerCase()
                .contains(searchController.text.toLowerCase()))
            .toList();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        'assets/image/arrownon.png',
                        width: 18,
                        height: 18,
                      ),
                    ),
                    gapW24,
                    Expanded(
                      child: CustomText(
                        align: TextAlign.start,
                        txt: "What gives you joy?",
                        fontSize: 24,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText:
                      "Search for and select the things that make you happy",
                  hintStyle: const TextStyle(color: Color(0xFF6BA5A9)),
                  prefixIcon: const Icon(Icons.search),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: filtered.map((item) {
                      final isSelected =
                          controller.selected.contains(item.name);
                      return GestureDetector(
                        onTap: () => controller.toggle(item.name),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 16),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF6BA5A9)
                                : const Color.fromARGB(255, 217, 237, 241),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            "${item.name}",
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomButton(
                    // onTap: controller.saveSelected,
                    onTap: () async {
                      //joyyy
                      await controller.saveSelected();
                      final profileController =
                          Get.find<ChangeProfileController>();
                      profileController.updateIndex(0);
                    },
                    text: "Save",
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      }),
    );
  }
}

class StressorsSelectionScreen extends StatefulWidget {
  const StressorsSelectionScreen({Key? key}) : super(key: key);

  @override
  State<StressorsSelectionScreen> createState() =>
      _StressorsSelectionScreenState();
}

class _StressorsSelectionScreenState extends State<StressorsSelectionScreen> {
  final StressorsSelectionController controller =
      Get.put(StressorsSelectionController());
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        titleSpacing: 16,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              "assets/image/stress_rant_home.png",
              width: 136.w,
              height: responsiveHelper.responsiveHeight(),
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final filtered = controller.allInterests
            .where((item) => item.name
                .toLowerCase()
                .contains(searchController.text.toLowerCase()))
            .toList();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        'assets/image/arrownon.png',
                        width: 18,
                        height: 18,
                      ),
                    ),
                    gapW24,
                    Expanded(
                      child: CustomText(
                        align: TextAlign.start,
                        txt: "Stressors?",
                        fontSize: 24,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText:
                      "Search for and select the things that make you stressed",
                  hintStyle: const TextStyle(color: Color(0xFF6BA5A9)),
                  prefixIcon: const Icon(Icons.search),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: filtered.map((item) {
                      final isSelected =
                          controller.selected.contains(item.name);
                      return GestureDetector(
                        onTap: () => controller.toggle(item.name),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 16),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF6BA5A9)
                                : const Color.fromARGB(255, 217, 237, 241),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            "${item.name}",
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomButton(
                    // onTap: controller.saveSelected,
                      onTap: () async {
                      //joyyy
                      await controller.saveSelected();
                      final profileController =
                          Get.find<ChangeProfileController>();
                      profileController.updateIndex(0);
                      
                    },
                    text: "Save",
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      }),
    );
  }
}
