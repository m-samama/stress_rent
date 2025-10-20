import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/feature/explore/controller/change_explore_controller.dart';
import 'package:stress_rant/feature/explore/controller/fetch_category_controller.dart';
import 'package:stress_rant/feature/explore/controller/fetch_single_stressor_controller.dart';

import 'package:stress_rant/feature/explore/screens/explore_detail_screen.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/helper/responsive_helper.dart';
import '../widgets/book_search_bar.dart';

// class ExploreScreen extends StatelessWidget {
//   ExploreScreen({super.key});

//   final List<String> imageList = [
//     "assets/image/explore_image_1.png",
//     "assets/image/explore_image_2.png",
//     "assets/image/explore_image_3.png",
//     "assets/image/explore_image_4.png",
//     "assets/image/explore_image_5.png",
//     "assets/image/explore_image_6.png",
//     "assets/image/explore_image_7.png",
//     "assets/image/explore_image_8.png",
//     "assets/image/explore_image_9.png",
//     "assets/image/explore_image_10.png",
//     "assets/image/explore_image_11.png",
//     "assets/image/explore_image_12.png",
//   ];

//   final List<String> itemName = [
//     "Chronic\nIllness",
//     "Dating",
//     "Disability",
//     "Divorce",
//     "Family",
//     "Finances",
//     "Marriage",
//     "Military",
//     "Pregnancy",
//     "Politics",
//     "Postpartum",
//     "Other",
//   ];

//   final searchController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
//     return Scaffold(
//       backgroundColor: Color(0xffF0F9FF),
//       body: Column(
//         children: [
//           // Header Section
//           Container(
//             width: double.infinity,
//             decoration: BoxDecoration(color: AppColors.primaryColor),
//             child: Column(
//               children: [
//                 SizedBox(height: 60.h),
//                 Padding(
//                   padding:
//                       const EdgeInsets.only(bottom: 20.0, left: 16, right: 28),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Image.asset(
//                         "assets/image/stress_rant_home.png",
//                         width: 136.w,
//                         height: responsiveHelper.responsiveHeight(),
//                         fit: BoxFit.cover,
//                       ),
//                       SizedBox(),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           BookSearchBar(
//             controller: searchController,
//             yourAction: () {
//               print("Search bar tapped!");
//             },
//             onChanged: (value) {
//               print("Searching for: $value");
//             },
//           ),
//           SizedBox(height: 8.h),

//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             child: CustomText(
//               text:
//                   "Tap a stressor to connect with others who are dealing with similar circumstances.",
//               fontSize: 15.sp,
//               fontWeight: FontWeight.w500,
//               color: Colors.black,
//             ),
//           ),
//           SizedBox(height: 8.h),

//           // ✅ Static Grid
//           _buildExploreItem(),

//           SizedBox(height: 90.h),
//         ],
//       ),
//     );
//   }

//   Widget _buildExploreItem() {
//     return Expanded(
//       child: Padding(
//         padding: EdgeInsets.only(left: 8, right: 8),
//         child: GridView.builder(
//           padding: EdgeInsets.only(top: 0),
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 3,
//             childAspectRatio: 1,
//           ),
//           itemCount: itemName.length,
//           itemBuilder: (context, index) {
//             return GestureDetector(
//               onTap: () {
//                 Get.to(() => ExploreDetailScreen());
//               },
//               child: Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child: SizedBox(
//                   height: 130.h,
//                   width: 130.w,
//                   child: Blur(
//                     blur: 2,
//                     borderRadius: BorderRadius.circular(6.r),
//                     overlay: Container(
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         color: Colors.black.withOpacity(0.3),
//                         borderRadius: BorderRadius.circular(6.r),
//                       ),
//                       child: Text(
//                         itemName[index],
//                         textAlign: TextAlign.center,
//                         style: GoogleFonts.dmSans(
//                           color: Colors.white,
//                           fontSize: 18.sp,
//                           fontWeight: FontWeight.bold,
//                           shadows: [
//                             Shadow(
//                               offset: Offset(2.8, 2.8),
//                               blurRadius: 3,
//                               color: Colors.black,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(6.r),
//                       child: Image.asset(
//                         imageList[index],
//                         fit: BoxFit.cover,
//                         height: 130.h,
//                         width: 130.w,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

class ExploreScreen extends StatelessWidget {
  ExploreScreen({super.key});

  final changeExploreScreen = Get.put(ChangeExploreController());
  final fetchCategory = Get.put(FetchCategoryController());
  final singleStressorController = Get.put(FetchSingleStressorController());
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      body: RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: () async {
          fetchCategory.fetchCategoryDetails();
        },
        child: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: AppColors.primaryColor),
              child: Column(
                children: [
                  SizedBox(
                    height: 60.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        bottom: 20.0, left: 16, right: 28),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          "assets/image/stress_rant_home.png",
                          width: 136.w,
                          height: responsiveHelper.responsiveHeight(),
                          fit: BoxFit.cover,
                        ),
                        SizedBox(),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // BookSearchBar(
            //   yourAction: () {},
            // ),

            BookSearchBar(
              controller: searchController,
              yourAction: () {
                print("Search bar tapped!");
              },
              onChanged: (value) {
                print("Searching for: $value");
              },
            ),
            SizedBox(height: 8.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: () => fetchCategory.fetchCategoryDetails(),
                child: CustomText(
                  text:
                      "Tap a stressor to connect with others who are dealing with similar circumstances.",
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Expanded(child: _buildExploreItem()),
            SizedBox(height: 90.h),
          ],
        ),
      ),
    );
  }

  Widget _buildExploreItem() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Obx(() {
        final categories = fetchCategory.postResponse.value?.stressor;

        if (fetchCategory.isLoading.value) {
          return Center(
            child: SpinKitSpinningLines(
              duration: const Duration(seconds: 2),
              size: 60,
              color: AppColors.primaryColor,
            ),
          );
        }

        if (categories == null || categories.isEmpty) {
          return Center(
            child: CustomText(
              text: "No Stressors Found",
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          );
        }

        return GridView.builder(
          padding: EdgeInsets.zero,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 1,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final stressor = categories[index];
            return GestureDetector(
              onTap: () async {
                changeExploreScreen.selectedTitle.value = stressor.name ?? '';
                changeExploreScreen.selectedStressorId.value =
                    stressor.id ?? '';
                await singleStressorController
                    .fetchSingleStressorDetails(stressor.id ?? '');
                Get.to(() => ExploreDetailScreen());
              },
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Blur(
                  blur: 2,
                  borderRadius: BorderRadius.circular(6.r),
                  overlay: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      stressor.name ?? '',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.dmSans(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        shadows: const [
                          Shadow(
                              offset: Offset(2, 2),
                              blurRadius: 3,
                              color: Colors.black),
                        ],
                      ),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                      color: Colors.grey[200],
                    ),
                    alignment: Alignment.center,
                    child: stressor.icon != null && stressor.icon!.isNotEmpty
                        ? Image.network(
                            stressor.icon ?? "",
                            height: 100.h,
                            width: 100.w,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.image_not_supported,
                                  size: 30, color: Colors.grey);
                            },
                          )
                        : const Icon(Icons.image, size: 30, color: Colors.grey),

                    // child: Text(
                    //   stressor.icon ?? "🙂",
                    //   style: TextStyle(fontSize: 40.sp),
                    // ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
