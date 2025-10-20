import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/feature/auth/controller/profile_stresser_controller.dart';

class StressLevelUI extends StatelessWidget {
  const StressLevelUI({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StressLevelController());
    final double width = MediaQuery.of(context).size.width;

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.stressLevels.isEmpty) {
        return const Center(child: Text("No Stress Levels Found"));
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //* Base Stack for icons, sticks & heart
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              //* Base Bar
              Container(
                height: 50.h,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  color: const Color(0xffCDEAF2),
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),

              //* Dandiyan + Icons (Dynamic)
              Positioned(
                top: -52,
                left: 20.w,
                right: 20.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:
                      List.generate(controller.stressLevels.length, (index) {
                    final item = controller.stressLevels[index];

                    return GestureDetector(
                      onTap: () => controller.selectBar(index),
                      child: Column(
                        children: [
                          // 👆 Emoji/Icon from API
                          Container(
                            padding: EdgeInsets.all(4.r),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: controller.selectedIndex.value == index
                                  ? Colors.blue.shade100
                                  : Colors.transparent,
                              border: Border.all(
                                color: controller.selectedIndex.value == index
                                    ? Colors.blueAccent
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Text(
                              item.emoji,
                              style: TextStyle(
                                fontSize: 16.sp,
                              ),
                            ),
                          ),

                          SizedBox(height: 4.h),

                          // 👇 Dandi (same as image)
                          Container(
                            height: 68.h,
                            width: 5.w,
                            decoration: BoxDecoration(
                              color: const Color(0xffABDAE2),
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(8.r),
                                bottom: Radius.circular(8.r),
                              ),
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0xffB2E0EA),
                                  Color(0xffA3D4DD),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  spreadRadius: 0.5,
                                  blurRadius: 2.5,
                                  offset: Offset(0, 1.8),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),

              //* Heart (Animated Move on Tap)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                top: 10,
                left: (width * 0.09) +
                    (controller.selectedIndex.value *
                        ((width - 100) / controller.stressLevels.length)),
                child: Image.asset(
                  "assets/image/heart_image.png",
                  height: 32.h,
                  width: 32.w,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}

// class StressLevelBarUI extends StatelessWidget {
//   const StressLevelBarUI({super.key});

//   double returnResponsiveSpacing(double width) {
//     if (width < 350) return 35;
//     if (width < 400) return 40;
//     return 45;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(StressLevelController());
//     final width = MediaQuery.of(context).size.width;

//     return Obx(() {
//       if (controller.isLoading.value) {
//         return const Center(child: CircularProgressIndicator());
//       }

//       final icons = controller.stressLevels;
//       if (icons.isEmpty) return const SizedBox();

//       return Stack(
//         clipBehavior: Clip.none,
//         children: [
//           //* Base container
//           Container(
//             height: 50.h,
//             width: double.infinity,
//             margin: EdgeInsets.symmetric(horizontal: 8.r),
//             decoration: BoxDecoration(
//               color: const Color(0xffABDAE2),
//               borderRadius: BorderRadius.circular(16.r),
//             ),
//           ),

//           //* Vertical bars
//           for (int i = 0; i < icons.length; i++)
//             Positioned(
//               top: -36,
//               left: 16.0 + (i * returnResponsiveSpacing(width)),
//               child: Column(
//                 children: [
//                   Stack(
//                     clipBehavior: Clip.none,
//                     alignment: Alignment.center,
//                     children: [
//                       // 👆 Bubble (description)
//                       Obx(() => controller.selectedIndex.value == i
//                           ? Positioned(
//                               top: -30,
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 8, vertical: 4),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.circular(12),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.2),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: Text(
//                                   icons[i].description,
//                                   style: TextStyle(
//                                     fontSize: 12.sp,
//                                     fontWeight: FontWeight.w500,
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                               ),
//                             )
//                           : const SizedBox()),

//                       // 👇 Icon (emoji)
//                       GestureDetector(
//                         onTap: () {
//                           controller.selectBar(i);
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.all(6),
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             border: Border.all(
//                               color: controller.selectedIndex.value == i
//                                   ? Colors.blueAccent
//                                   : Colors.transparent,
//                               width: 2,
//                             ),
//                           ),
//                           child: Text(
//                             icons[i].emoji,
//                             style: const TextStyle(fontSize: 22),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),

//                   SizedBox(height: 3.h),

//                   // 👇 Stick/Bar
//                   GestureDetector(
//                     onTap: () {
//                       controller.selectBar(i);
//                     },
//                     child: Container(
//                       height: 60.h,
//                       width: 5.w,
//                       decoration: BoxDecoration(
//                         color: _hexToColor(icons[i].color),
//                         borderRadius: BorderRadius.circular(2.r),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             spreadRadius: 0.5,
//                             blurRadius: 2.5,
//                             offset: const Offset(0, 2.7),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//           //* ❤️ Circular button that moves with selection
//           Obx(() {
//             return AnimatedPositioned(
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeInOut,
//               top: 7.5,
//               left: 18 +
//                   (controller.selectedIndex.value *
//                       returnResponsiveSpacing(width)) -
//                   10,
//               child: GestureDetector(
//                 onTap: () {
//                   debugPrint("Heart tapped on level ${controller.selectedIndex.value + 1}");
//                 },
//                 child: Image.asset(
//                   "assets/image/heart_image.png",
//                   height: 40.38.h,
//                   width: 41.w,
//                 ),
//               ),
//             );
//           }),
//         ],
//       );
//     });
//   }

//   Color _hexToColor(String code) {
//     return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
//   }
// }
