import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/auth/controller/stressor_icon_controller.dart';

class ChapterDropdown extends StatelessWidget {
  ChapterDropdown({super.key});

  final stressorController = Get.put(StressorIconControllerdrop());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (stressorController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (stressorController.stressorList.isEmpty) {
        return const Text("No stressors available");
      }

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade400),
          color: Colors.white,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            hint: const Text("Select Stressor"),
            value: stressorController.selectedStressorId.value.isEmpty
                ? null
                : stressorController.selectedStressorId.value,
            onChanged: (String? newValue) {
              if (newValue != null) {
                stressorController.selectedStressorId.value = newValue;
                debugPrint("✅ Selected Stressor ID: $newValue");
              }
            },
            items: stressorController.stressorList.map((stressor) {
              return DropdownMenuItem<String>(
                value: stressor.id,
                child: Text(stressor.name),
              );
            }).toList(),
          ),
        ),
      );
    });
  }
}


// class ChapterDropdown extends StatelessWidget {
//   ChapterDropdown({super.key});

//   final List<String> chapters = [
//     "Postpartum",
//     "Chronic Illness",
//     "Disability",
//     "Divorce",
//     "Family",
//   ];

//   final controller = Get.put(DropdownController());
//   final fetchController = Get.put(FetchCategoryController());

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: Colors.grey.shade400),
//         color: Colors.white,
//       ),
//       child: DropdownButtonHideUnderline(
//         child: Obx(() {
//           final stressors = fetchController.postResponse.value?.stressor;

//           if (stressors == null || stressors.isEmpty) {
//             return const SizedBox(); // Or loading indicator
//           }

//           return DropdownButton2<String>(
//             isExpanded: true,
//             value: controller.selectedChapter.value.isEmpty ? null : controller.selectedChapter.value,
//             hint: const Text("Select Stressor"),
//             onChanged: (String? newValue) {
//               if (newValue != null) {
//                 controller.selectedChapter.value = newValue;

//                 //* Save the corresponding ID
//                 final selected = stressors.firstWhereOrNull((s) => s.name == newValue);
//                 if (selected != null) {
//                   fetchController.selectedStressorId.value = selected.id;
//                   debugPrint("Selected Stressor ID: ${selected.id}");
//                 }
//               }
//             },
//             items: stressors.map((stressor) {
//               return DropdownMenuItem<String>(
//                 value: stressor.name,
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 10),
//                   child: CustomText(
//                     text: stressor.name,
//                     fontSize: 17.sp,
//                     fontWeight: FontWeight.w400,
//                     color: const Color(0xff000000),
//                   ),
//                 ),
//               );
//             }).toList(),
//             iconStyleData: IconStyleData(
//               icon: Obx(() => controller.isClicked.value
//                   ? const Icon(Icons.keyboard_arrow_up, color: Colors.black)
//                   : const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black)),
//             ),
//             dropdownStyleData: DropdownStyleData(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 color: Colors.white,
//               ),
//               padding: const EdgeInsets.symmetric(vertical: 10),
//               offset: const Offset(0, -8),
//             ),
//           );
//         }),
//       ),

//     );
//   }

// }
