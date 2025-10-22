import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/feature/auth/controller/profile_stresser_controller.dart';

class StressLevelUI extends StatelessWidget {
  const StressLevelUI({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StressLevelController());
    final double heartSize = 32.w;

    return Obx(() {
      // Loader
      if (controller.isLoading.value) {
        return const StressLevelShimmer();
      }

      // Empty
      if (controller.stressLevels.isEmpty) {
        return const Center(child: Text("No Stress Levels Found"));
      }

      // ✅ Generate bar keys only once (when list changes)
      if (controller.barKeys.isEmpty ||
          controller.barKeys.length != controller.stressLevels.length) {
        controller.barKeys = List.generate(
          controller.stressLevels.length,
          (_) => GlobalKey(),
        );

        // Set initial heart position after first frame
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final firstBox = controller
              .barKeys[controller.selectedIndex.value].currentContext
              ?.findRenderObject() as RenderBox?;
          if (firstBox != null) {
            final pos = firstBox.localToGlobal(Offset.zero);
            controller.heartLeft.value =
                pos.dx + (firstBox.size.width / 2) - (heartSize / 2);
          }
        });
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              //* Base Bar
              Container(
                height: 50.h,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  color: const Color(0xffCDEAF2),
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),

              //* Bars + Emojis
              Positioned(
                top: -40,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(
                      controller.stressLevels.length,
                      (index) {
                        final item = controller.stressLevels[index];

                        return GestureDetector(
                          onTap: () async {
                            controller.selectBar(index);

                            // Ensure UI frame is ready before calculating
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              final box = controller
                                  .barKeys[index].currentContext
                                  ?.findRenderObject() as RenderBox?;
                              if (box != null) {
                                final pos = box.localToGlobal(Offset.zero);
                                controller.heartLeft.value = pos.dx +
                                    (box.size.width / 2) -
                                    (heartSize / 2);
                              }
                            });
                          },
                          child: Column(
                            key: controller.barKeys[index],
                            children: [
                              Container(
                                padding: EdgeInsets.all(1.r),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: controller.selectedIndex.value == index
                                      ? Colors.blue.shade100
                                      : Colors.transparent,
                                  border: Border.all(
                                    color:
                                        controller.selectedIndex.value == index
                                            ? Colors.blueAccent
                                            : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: Image.network(
                                  item.emoji ?? "",
                                  height: 14,
                                  width: 14,
                                  errorBuilder: (_, __, ___) =>
                                      const Icon(Icons.error, size: 14),
                                ),
                              ),
                              SizedBox(height: 4.h),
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
                                      offset: const Offset(0, 1.8),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              //* ❤️ Heart (Animated)
              Obx(() {
                return AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  top: 10,
                  left: controller.heartLeft.value,
                  child: Image.asset(
                    "assets/image/heart_image.png",
                    height: heartSize,
                    width: heartSize,
                  ),
                );
              }),
            ],
          ),
        ],
      );
    });
  }
}

class StressLevelShimmer extends StatelessWidget {
  const StressLevelShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final double heartSize = 32.w;
    final screenWidth = MediaQuery.maybeOf(context)?.size.width ?? 360.w;

    return Shimmer.fromColors(
      baseColor: const Color(0xFFD6F0FA),
      highlightColor: const Color(0xFFF0F9FF),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              //* Base bar background
              Container(
                height: 50.h,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),

              //* Fake emoji circles + bars
              Positioned(
                top: -40,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(6, (index) {
                      return Column(
                        children: [
                          Container(
                            height: 18,
                            width: 18,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Container(
                            height: 68.h,
                            width: 5.w,
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),

              //* Fake heart shimmer (safe width)
              Positioned(
                top: 10,
                left: screenWidth / 2 - (heartSize / 2),
                child: Container(
                  height: heartSize,
                  width: heartSize,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
