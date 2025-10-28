import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/size_config.dart';
import 'package:stress_rant/feature/bottom_nav/controller/bottom_nav_controller.dart';
import 'package:stress_rant/feature/bottom_nav/screens/home_nav_screen.dart';
import 'package:stress_rant/feature/bottom_nav/widgets/bottom_nav_btn.dart';
import 'package:stress_rant/feature/home/controller/search_controller.dart'
    as MySearch;
import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';
import 'package:stress_rant/feature/post/screens/post_screen.dart';
import 'package:stress_rant/feature/profile/screens/user_profile.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void handleNavTap(int index) async {
      final controller = Get.find<BottomNavController>();

      // Sab se pehle home screen pe le jao
      await Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomeNavScreen()),
        (route) => false,
      );

      // Thoda delay tak controller set hone ka wait karo
      await Future.delayed(const Duration(milliseconds: 150));

      // Ab correct tab open karo
      controller.updateIndex(index);
    }

    //  final controller = Get.put(BottomNavController(), tag: 'search_nav');
    final controller = Get.find<BottomNavController>();
    String timeAgo(DateTime dt) {
      final diff = DateTime.now().difference(dt);
      if (diff.inDays > 0) return "${diff.inDays}d";
      if (diff.inHours > 0) return "${diff.inHours}h";
      if (diff.inMinutes > 0) return "${diff.inMinutes}m";
      return "now";
    }

    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    final MySearch.SearchController searchController =
        Get.put(MySearch.SearchController());
    final TextEditingController searchFieldController = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFB),
      appBar: AppBar(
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

      /// BODY
      body: Stack(
        children: [
          Column(
            children: [
              ///  SEARCH BAR
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                                    ClipOval(
                                      child: Image.network(
                                        post.user.avatar,
                                        width: 32,
                                        height: 32,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => UserProfileScreen(
                                                  userId: post.user.id),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          post.user.username,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.primaryColordark,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Text(
                                      post.stressor.name,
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
                                  padding:
                                      const EdgeInsets.only(left: 40, top: 6),
                                  child: Text(
                                    post.content,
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
                                      timeAgo(
                                        DateTime.tryParse(post.createdAt) ??
                                            DateTime.now(),
                                      ),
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
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child:
                  //  CustomBottomNavBar(),
                  Container(
                width: AppSizes.screenWidth,
                height: AppSizes.blockSizeHorizontal * 20,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      bottom: 0,
                      top: 0,
                      left: AppSizes.blockSizeHorizontal * 3,
                      right: AppSizes.blockSizeHorizontal * 3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          BottomNavBtn(
                            icon: "assets/icons/selected_home.png",
                            unSelectedIcon: "assets/icons/home.png",
                            currentIndex: controller.currentIndex.value,
                            index: 0,
                            bottomText: "Home",
                            onPressed: handleNavTap,
                          ),
                          BottomNavBtn(
                            icon: "assets/icons/selected_search.png",
                            unSelectedIcon: "assets/icons/search.png",
                            currentIndex: controller.currentIndex.value,
                            index: 1,
                            bottomText: "Explore",
                            onPressed: handleNavTap,
                          ),
                          SizedBox(width: AppSizes.blockSizeHorizontal * 12),
                          BottomNavBtn(
                            icon: "assets/icons/selected_message.png",
                            unSelectedIcon: "assets/icons/message.png",
                            currentIndex: controller.currentIndex.value,
                            index: 3,
                            bottomText: "Chat",
                            onPressed: handleNavTap,
                          ),
                          BottomNavBtn(
                            icon: "assets/icons/selected_profile.png",
                            unSelectedIcon: "assets/icons/profile.png",
                            currentIndex: controller.currentIndex.value,
                            index: 4,
                            bottomText: "Profile",
                            onPressed: handleNavTap,
                          ),
                        ],
                      ),
                    ),
                    Obx(
                      () => AnimatedPositioned(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.decelerate,
                        top: -AppSizes.blockSizeHorizontal * 0.5,
                        left: controller.animatedPositionedLeftValue(),
                        child: controller.currentIndex.value == 2
                            ? const SizedBox()
                            : Container(
                                height: AppSizes.blockSizeHorizontal * 0.8,
                                width: AppSizes.blockSizeHorizontal * 12,
                                decoration: BoxDecoration(
                                  color: const Color(0xff86C5D8),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                      ),
                    ),
                    Positioned(
                      top: -AppSizes.blockSizeHorizontal * 4,
                      left: (AppSizes.screenWidth / 2) -
                          (AppSizes.blockSizeHorizontal * 7.2),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PostScreen()),
                          );
                        },
                        child: Column(
                          children: [
                            FloatingActionButton(
                              onPressed: () {
                                controller.updateSelectedBar();
                              },
                              backgroundColor: AppColors.primaryColor,
                              shape: const CircleBorder(),
                              child: const Icon(
                                Icons.add,
                                size: 50,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Obx(() {
                              return controller.currentIndex.value == 2
                                  ? Container(
                                      height:
                                          AppSizes.blockSizeHorizontal * 0.8,
                                      width: AppSizes.blockSizeHorizontal * 12,
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryColor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    )
                                  : const SizedBox();
                            }),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
