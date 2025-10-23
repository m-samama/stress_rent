import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import '../controller/gender_dropdown_controller.dart';

class DropdownStressorIcon extends StatefulWidget {
  final List<String> genderList; // List of asset image paths
  final String selectedHint;
  final IconData icon;

  const DropdownStressorIcon({
    super.key,
    required this.genderList,
    required this.selectedHint,
    required this.icon,
  });

  @override
  State<DropdownStressorIcon> createState() => _DropdownStressorIconState();
}

class _DropdownStressorIconState extends State<DropdownStressorIcon> {
  final controller = Get.find<IconStyleDropdownController>();

  final List<String> titles = ["Classic", "Cat", "Dog"]; // labels

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: Obx(() => DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                borderRadius: BorderRadius.circular(10),
                isExpanded: true,
                value: controller.selectedGender.value == "Select"
                    ? null
                    : controller.selectedGender.value,
                hint: Row(
                  children: [
                    Icon(widget.icon, color: AppColors.primaryColor),
                    SizedBox(width: 10.w),
                    Text(
                      widget.selectedHint,
                      style: GoogleFonts.dmSans(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.black.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.black54,
                ),
                items: List.generate(widget.genderList.length, (index) {
                  return DropdownMenuItem<String>(
                    value: titles[index],
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          titles[index],
                          style: GoogleFonts.dmSans(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: Image.asset(
                            widget.genderList[index],
                            height: 24,
                            width: 24,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                onChanged: (value) {
                  if (value != null) {
                    controller.updateGender(value);
                  }
                },
                dropdownColor: Colors.white,
              ),
            )),
      ),
    );
  }
}

// class DropdownStressorIcon extends StatelessWidget {
//   DropdownStressorIcon(
//       {super.key,
//       required this.genderList,
//       required this.selectedHint,
//       required this.icon});

//   final controller = Get.find<IconStyleDropdownController>();

//   final List<String> genderList;
//   final String selectedHint;
//   final IconData icon;
//   final List<String> iconTitle = [
//     "Sad",
//     "Frustrated",
//     "Crying",
//     "Mischievous",
//     "Shocked",
//     "Angry",
//     "Excited",
//     "Confident",
//     "Awkward",
//     "Indifferent",
//     "Sleepy",
//     "Serious",
//     "Cool",
//     "Bored",
//     "Playful",
//     "Calm",
//     "Happy",
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final totalLength = iconTitle.length;
//     return Container(
//       width: double.infinity, // Adjust width
//       padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           // Gender Icon
//           Icon(
//             icon,
//             color: AppColors.primaryColor,
//           ),
//           SizedBox(width: 10.w),

//           //* Dropdown Button with GetX
//           Expanded(
//             child: Obx(() => DropdownButtonHideUnderline(
//                   child: DropdownButton<String>(
//                     value: controller.selectedGender.value == "Select"
//                         ? null
//                         : controller.selectedGender.value,
//                     hint: Text(
//                       selectedHint,
//                       style: GoogleFonts.dmSans(
//                           fontSize: 15.sp,
//                           fontWeight: FontWeight.w400,
//                           color: Colors.black.withValues(alpha: 0.6)),
//                     ),
//                     isExpanded: true,
//                     icon: const Icon(Icons.keyboard_arrow_down),
//                     items: List.generate(genderList.length, (index) {
//                       return DropdownMenuItem<String>(
//                         value: genderList[index],
//                         child: Row(
//                           children: [
//                             Image.network(genderList[index],
//                                 height: 20, width: 20, fit: BoxFit.cover),
//                             const SizedBox(width: 8),
//                             Text(
//                               totalLength > index
//                                   ? iconTitle[index]
//                                   : "Excited",
//                               style: GoogleFonts.dmSans(
//                                 fontSize: 15.sp,
//                                 fontWeight: FontWeight.w400,
//                                 color: Colors.black.withValues(alpha: 0.6),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }),
//                     onChanged: (newValue) {
//                       if (newValue != null) {
//                         controller.updateGender(newValue);
//                       }
//                     },
//                   ),
//                 )),
//           ),
//         ],
//       ),
//     );
//   }
// }
