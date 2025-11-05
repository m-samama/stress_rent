import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/common_widgets/custom_text.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/explore/controller/change_explore_controller.dart';
import 'package:stress_rant/feature/explore/controller/fetch_category_controller.dart';
import 'package:stress_rant/feature/explore/controller/fetch_single_stressor_controller.dart';
import 'package:stress_rant/feature/explore/screens/explore_detail_screen.dart';

import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';

import 'package:stress_rant/feature/home/screens/notification.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:shimmer/shimmer.dart';

class ExploreSearch extends StatelessWidget {
  const ExploreSearch({super.key});

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    final exploreSearchController = Get.put(ExploreSearchController());
    final changeExploreController = Get.put(ChangeExploreController());
    final singleStressorController = Get.put(FetchSingleStressorController());
    final TextEditingController searchFieldController = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      body: Column(
        children: [
          // 🔷 Header Section
          Container(
            width: double.infinity,
            decoration: BoxDecoration(color: AppColors.primaryColor),
            child: Column(
              children: [
                SizedBox(height: 60.h),
                Padding(
                  padding:
                      const EdgeInsets.only(bottom: 20.0, left: 16, right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        "assets/image/stress_rant_home.png",
                        width: 136.w,
                        height: responsiveHelper.responsiveHeight(),
                        fit: BoxFit.cover,
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Get.to(() => const Notificationpost()),
                            child: Image.asset(
                              "assets/image/bell.png",
                              height: 35.h,
                              width: 35.w,
                            ),
                          ),
                          // SizedBox(width: 8.w),
                          // GestureDetector(
                          //   onTap: () {
                          //     FocusScope.of(context).requestFocus(FocusNode());
                          //   },
                          //   child: Image.asset(
                          //     "assets/icons/search_icon.png",
                          //     height: 26.h,
                          //     width: 26.w,
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 🔍 Search Field
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // 🔙 Back Button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(
                    'assets/image/arrownon.png',
                    width: 22.w,
                    height: 22.h,
                  ),
                ),
                SizedBox(
                    width: 8.w), // spacing between back arrow & search field

                    // as i mentioned previously you cannot reply to a reply, you should be able to reply again and again

                // 🔍 Search Field
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: TextField(
                      controller: searchFieldController,
                      onChanged: exploreSearchController.onSearchChanged,
                      decoration: const InputDecoration(
                        hintText: 'Search stressors...',
                        border: InputBorder.none,
                        suffixIcon: Icon(Icons.search, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 🧠 Search Info Text
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 16),
          //   child: CustomText(
          //     txt:
          //         "Tap a stressor to connect with others who are dealing with similar circumstances.",
          //     fontSize: 18.sp,
          //     fontWeight: FontWeight.w500,
          //     color: Colors.black,
          //   ),
          // ),
          SizedBox(height: 8.h),

          // 🔄 Results
          Expanded(
            child: Obx(() {
              if (exploreSearchController.isLoading.value) {
                return const PostShimmerLoader();
              }

              if (exploreSearchController.hasNoResults) {
                return Center(
                  child: CustomText(
                    txt: "No Search found",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                  ),
                );
              }

              final results = exploreSearchController.results;

              return GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1,
                ),
                itemCount: results.length,
                itemBuilder: (context, index) {
                  final stressor = results[index].data;

                  return GestureDetector(
                    onTap: () async {
                      changeExploreController.selectedTitle.value =
                          stressor.name;
                      changeExploreController.selectedStressorId.value =
                          stressor.id;
                      await singleStressorController
                          .fetchSingleStressorDetails(stressor.id);
                      Get.to(() => ExploreDetailScreen());
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // 🔲 Background image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.network(
                              stressor.icon,
                              height: double.infinity,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Shimmer.fromColors(
                                  baseColor: AppColors.primaryColor,
                                  highlightColor: AppColors.primaryColordark,
                                  child: Container(
                                    color: Colors.white,
                                    height: double.infinity,
                                    width: double.infinity,
                                  ),
                                );
                              },
                              errorBuilder: (_, __, ___) => Container(
                                color: Colors.grey[300],
                                alignment: Alignment.center,
                                child: const Icon(Icons.image_not_supported,
                                    color: Colors.grey, size: 30),
                              ),
                            ),
                          ),

                          // 🔤 Overlay text
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              stressor.name,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.dmSans(
                                color: Colors.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                shadows: const [
                                  Shadow(
                                    offset: Offset(2, 2),
                                    blurRadius: 3,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          SizedBox(height: 80.h),
        ],
      ),
    );
  }
}
