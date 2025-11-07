import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';

import 'package:stress_rant/feature/home/controller/search_controller.dart'
    as MySearch;
import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';

import 'package:stress_rant/feature/profile/screens/user_profile.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // String timeAgo(DateTime dt) {
    //   final diff = DateTime.now().difference(dt);
    //   if (diff.inDays > 0) return "${diff.inDays}d";
    //   if (diff.inHours > 0) return "${diff.inHours}h";
    //   if (diff.inMinutes > 0) return "${diff.inMinutes}m";
    //   return "now";
    // }

    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    final MySearch.SearchController searchController =
        Get.put(MySearch.SearchController());
    final TextEditingController searchFieldController = TextEditingController();

    return Container(
      color: const Color(0xffF8FAFB),
      child: Column(
        children: [
          AppBar(
            backgroundColor: AppColors.primaryColor,
            elevation: 0,
            automaticallyImplyLeading: false,
            toolbarHeight: 100.h,
            titleSpacing: 16,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  "assets/image/stress_rant_home.png",
                  width: 136.w,
                  height: responsiveHelper.responsiveHeight(),
                  fit: BoxFit.fill,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 30.h),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const Notificationpost()),
                          );
                        },
                        child: Image.asset(
                          "assets/image/bell.png",
                          height: 35.h,
                          width: 35.w,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Image.asset(
                        "assets/icons/search_icon.png",
                        height: 26.h,
                        width: 26.w,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          ///  SEARCH BAR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                controller: searchFieldController,
                // onChanged: (value) {
                //   if (value.isNotEmpty) {
                //     searchController.fetchSearchResults(value);
                //   } else {
                //     searchController.clearResults();
                //   }
                // },
                onChanged: searchController.onSearchChanged,

                decoration: const InputDecoration(
                  hintText: 'Search...',
                  border: InputBorder.none,
                  suffixIcon: Icon(Icons.search, color: Colors.grey),
                ),
              ),
            ),
          ),

          /// SEARCH RESULTS
          Expanded(
            child: Obx(() {
              if (searchController.isLoading.value) {
                return const PostShimmerLoader();
              }

              if (searchController.hasNoResults) {
                return const Center(child: Text("No results found"));
              }

              /// Render based on item_type
              return ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                itemCount: searchController.results.length,
                itemBuilder: (context, index) {
                  final result = searchController.results[index];
                  final post = result.data;

                  /// Only handling "post" type for now
                  if (result.itemType == "post") {
                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: Color(0xffE0F0F5)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Header Row
                            Row(
                              children: [
                                post.user.stressLevel?.emoji != null &&
                                        post.user.stressLevel!.emoji!
                                            .startsWith('http')
                                    ? Image.network(
                                        post.user.stressLevel!.emoji ?? "",
                                        width: 25,
                                        height: 25,
                                        fit: BoxFit.fill,
                                        errorBuilder: (_, __, ___) =>
                                            Image.asset(
                                          "assets/image/default.png",
                                          width: 25,
                                          height: 25,
                                        ),
                                      )
                                    : Image.asset(
                                        post.user.stressLevel?.emoji ??
                                            "assets/image/default.png",
                                        width: 25,
                                        height: 25,
                                        fit: BoxFit.fill,
                                      ),
                                // ClipOval(
                                //   child: Image.network(
                                //     post.user.avatar,
                                //     width: 32,
                                //     height: 32,
                                //     fit: BoxFit.cover,
                                //   ),
                                // ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => UserProfileScreen(
                                              userId: post.user.id ?? ""),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      post.user.username ?? "",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primaryColordark,
                                      ),
                                    ),
                                  ),
                                ),
                                Text(
                                  post.stressor.name ?? "",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                Image.asset(
                                  'assets/image/Vector.png',
                                  width: 18,
                                  height: 18,
                                ),
                              ],
                            ),

                            /// Content
                            Padding(
                              padding: const EdgeInsets.only(left: 40, top: 6),
                              child: Text(
                                post.content ?? "",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black87,
                                ),
                              ),
                            ),

                            const SizedBox(height: 6),

                            /// Footer
                            Row(
                              children: [
                                Text("${post.engagement.commentsCount}"),
                                const SizedBox(width: 4),
                                Image.asset(
                                  'assets/image/Vector2.png',
                                  width: 18,
                                  height: 18,
                                ),
                                const Spacer(),
                                Image.asset(
                                  'assets/image/Vector (1).png',
                                  width: 15,
                                  height: 15,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  // timeAgo(
                                  //   DateTime.tryParse(post.createdAt ?? "") ??
                                  //       DateTime.now(),
                                  // ),

                                  post.createdAtFormatted ?? "Just now",
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  /// Agar kisi aur type ka item aaye
                  return const SizedBox.shrink();
                },
              );
            }),
          ),
        ],
      ),
    );

    // return Scaffold(

    //   /// BODY
    //   body:
    //   Stack(
    //     children: [

    //     ],
    //   ),

    // );
  }
}
