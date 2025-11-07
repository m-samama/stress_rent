import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/feature/bottom_nav/screens/screens.dart';
import 'package:stress_rant/feature/explore/controller/change_explore_controller.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
import 'package:stress_rant/feature/post/screens/post_screen.dart';
import '../../../../core/utils/size_config.dart';
import '../controller/bottom_nav_controller.dart';
import '../widgets/bottom_nav_btn.dart';

class HomeNavScreen extends StatefulWidget {
  HomeNavScreen({super.key});

  @override
  State<HomeNavScreen> createState() => _HomeNavScreenState();
}

class _HomeNavScreenState extends State<HomeNavScreen> {
  @override
void initState() {
  super.initState();
  Get.put(ChangeHomeController());
  Get.put(ChangeExploreController());
  Get.put(ChangeSearchController());
}

  final controller = Get.find<BottomNavController>();

  @override
  Widget build(BuildContext context) {
    AppSizes().initSizes(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: PageView(
              physics: NeverScrollableScrollPhysics(),
              controller: controller.pageController,
              onPageChanged: (index) {
                controller.currentIndex.value = index;
              },
              children: screens,
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: _buildBottomNavBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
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
                  onPressed: controller.updateIndex,
                ),
                BottomNavBtn(
                  icon: "assets/icons/selected_search.png",
                  unSelectedIcon: "assets/icons/search.png",
                  currentIndex: controller.currentIndex.value,
                  index: 1,
                  bottomText: "Explore",
                  onPressed: controller.updateIndex,
                ),
                SizedBox(width: AppSizes.blockSizeHorizontal * 12),
                BottomNavBtn(
                  icon: "assets/icons/selected_message.png",
                  unSelectedIcon: "assets/icons/message.png",
                  currentIndex: controller.currentIndex.value,
                  index: 3,
                  bottomText: "Chat",
                  onPressed: controller.updateIndex,
                ),
                BottomNavBtn(
                  icon: "assets/icons/selected_profile.png",
                  unSelectedIcon: "assets/icons/profile.png",
                  currentIndex: controller.currentIndex.value,
                  index: 4,
                  bottomText: "Profile",
                  onPressed: controller.updateIndex,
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
                  ? SizedBox()
                  : Container(
                      height: AppSizes.blockSizeHorizontal * 0.8,
                      width: AppSizes.blockSizeHorizontal * 12,
                      decoration: BoxDecoration(
                        color: Color(0xff86C5D8),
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
// controller.updateSelectedBar();
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => PostScreen()));
              },
              child: Column(
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      controller.updateSelectedBar();
                    },
                    backgroundColor: AppColors.primaryColor,
                    shape: const CircleBorder(),
                    child: Icon(
                      Icons.add,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () {
                      return controller.currentIndex.value == 2
                          ? Container(
                              height: AppSizes.blockSizeHorizontal * 0.8,
                              width: AppSizes.blockSizeHorizontal * 12,
                              decoration: BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            )
                          : SizedBox();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}




class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomNavController>();
    AppSizes().initSizes(context);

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

    return 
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
                  MaterialPageRoute(builder: (context) => PostScreen()),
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
                            height: AppSizes.blockSizeHorizontal * 0.8,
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
    );
 
  }
}
