import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';
import 'package:stress_rant/core/components/custom_button.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/profile/controller/update_stress_controller.dart';
import 'package:stress_rant/feature/profile/screens/add.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/components/custom_title_text.dart';
import '../../../core/utils/app_colors.dart';
import '../../auth/controller/gender_dropdown_controller.dart';
import '../../auth/controller/stressor_icon_controller.dart';
import '../controller/change_profile_controller.dart';
import '../controller/fetch_profile_controller.dart';
import '../controller/profile_bar_controller.dart';
import '../controller/profile_controller.dart';
import '../controller/progress_controller.dart';

class EditProfile extends StatelessWidget {
  final progressController = Get.find<ProgressController>();

  final controller = Get.find<ChangeProfileController>();
  final profileController = Get.find<ProfileController>();
  final iconController = Get.find<IconStyleDropdownController>();
  final barController = Get.put(BarController());
  final fetchProfile = Get.put(FetchProfileController());
  final fetchIcons = Get.put(StressorIconController());
  final updateProfileIconStyle = Get.put(UpdateStressController());

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      hint: Text(
        label,
        style: TextStyle(fontSize: 12),
      ),
      prefixIcon: Icon(icon, color: Colors.grey[700]),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      floatingLabelBehavior: FloatingLabelBehavior.never,
    );
  }

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController postController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  Widget _bioField() {
    return Stack(
      children: [
        TextField(
          controller: bioController,
          maxLines: 5,
          decoration: const InputDecoration(
            hint: Text(
              "Bio",
              style: TextStyle(fontSize: 12),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.fromLTRB(40, 14, 12, 12),
          ),
        ),
        const Positioned(
          top: 14,
          left: 8,
          child: Icon(Icons.text_snippet, color: Colors.grey),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    debugPrint(
        "++++++++++++++++++++++++++++++Width++++++++++++++++++++++++++++++++++$width");
    // ignore: unused_local_variable
    final double spacing = 19.2;

    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    return Scaffold(
      backgroundColor: Color(0xffF0F9FF),
      body: RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: () async {
          await fetchProfile.fetchProfileDetails();
          barController.selectedIcon();
          fetchIcons.fetchStressorIcons();
        },
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Column(
                children: [
                  //* App bar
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
                            bottom: 20.0,
                            left: 16,
                            right: 16,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/image/stress_rant_home.png",
                                width: 136.w,
                                height: responsiveHelper.responsiveHeight(),
                                fit: BoxFit.cover,
                              ),
                              GestureDetector(
                                onTap: () {
                                  //* changeHomeController.updateIndex(1);
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/edit.png",
                                      height: 25.h,
                                      width: 25.w,
                                    ),
                                    SizedBox(
                                      width: 8.w,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        controller.updateIndex(2);
                                      },
                                      child: Image.asset(
                                        "assets/icons/setting.png",
                                        height: 25.h,
                                        width: 25.w,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  //* Background Image
                  Image.asset(
                    "assets/image/profile_background.png",
                    height: 200.h,
                    width: 440.w,
                    fit: BoxFit.cover,
                  ),

                  gapH32,

                  // Username TextField
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Username",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 12)),
                        const SizedBox(height: 6),
                        TextField(
                          controller: usernameController,
                          decoration:
                              _inputDecoration("Username", Icons.person),
                        ),
                        const SizedBox(height: 15),
                        Text("Latest Post",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 12)),
                        const SizedBox(height: 6),
                        TextField(
                          controller: postController,
                          decoration:
                              _inputDecoration("Latest Post", Icons.article),
                        ),
                        const SizedBox(height: 15),
                        const Text("Bio",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 12)),
                        const SizedBox(height: 6),
                        _bioField(),
                      ],
                    ),
                  ),

                  //* Interest & Goals
                  interestAndGoals(),

                  SizedBox(
                    height: 110.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CustomButton(
                        onTap: () {
                          final updateCtrl = Get.find<UpdateStressController>();

                          updateCtrl.username.text = usernameController.text;
                          updateCtrl.bio.text = bioController.text;
                          updateCtrl.avatar.text =
                              "https://example.com/avatar.jpg";

                          updateCtrl.updateStressIconStyle();
                        },
                        text: "Save"),
                  ),
                  // ElevatedButton(
                  //     onPressed: () {
                  //       final updateCtrl = Get.find<UpdateStressController>();

                  //       updateCtrl.username.text = usernameController.text;
                  //       updateCtrl.bio.text = bioController.text;
                  //       updateCtrl.avatar.text =
                  //           "https://example.com/avatar.jpg";

                  //       updateCtrl.updateStressIconStyle();
                  //     },
                  //     child:

                  //     //  Text("Update Profile"),
                  //     ),
                  gapH20,
                ],
              ),

              //* Profile Picture

              //* Profile Picture
              Positioned(
                left: 150,
                top: responsiveHelper.responseTop(),
                child: Stack(
                  children: [
                    Container(
                      height: 105.h,
                      width: 105.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xffEEf0f8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: ClipOval(
                          child: Image.asset(
                            "assets/image/profile_picture.png",
                            width: 108.w,
                            height: 108.h,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 7,
                      right: 7,
                      child: Image.asset(
                        "assets/image/profileedit.png",
                        width: 25.w,
                        height: 25.h,
                      ),
                      //  Obx(
                      //   () => Image.network(
                      //     barController.selectedStickerPath.value,
                      //     width: 33.w,
                      //     height: 33.h,
                      //   ),
                      // ),
                    ),
                
                
                  ],
                ),
              ),

              // Positioned(
              //   left: 150,
              //   top: responsiveHelper.responseTop(),
              //   child: Stack(
              //     children: [
              //       Container(
              //         height: 105.h,
              //         width: 105.w,
              //         decoration: BoxDecoration(
              //           shape: BoxShape.circle,
              //           color: Color(0xffEEf0f8),
              //         ),
              //         child: Padding(
              //           padding: const EdgeInsets.all(2.0),
              //           child: ClipOval(
              //             child: Image.asset(
              //               "assets/image/profile_picture.png",
              //               width: 108.w,
              //               height: 108.h,
              //             ),
              //           ),
              //         ),
              //       ),
              //       Positioned(
              //         bottom: 7,
              //         right: 7,
              //         child: GestureDetector(
              //           onTap: () {
              //             debugPrint("You have pressed on the image");
              //           },
              //           child: Obx(
              //             () => Image.asset(
              //               "assets/image/profileedit.png",
              //               width: 25.w,
              //               height: 25.h,
              //             ),
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget statItem(String value, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.dmSans(
              fontWeight: FontWeight.w700,
              fontSize: 19.sp,
              color: Color(0xff29605E),
            ),
          ),
          Text(
            label,
            style: GoogleFonts.dmSans(
                color: Colors.black.withValues(alpha: 0.6),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }

  double returnResponsiveSpacing(double width) {
    const double baseWidth = 360.0;
    const double baseSpacing = 19.2;
    const double spacingPer50px = 2.8;

    double difference = width - baseWidth;
    double scale = difference / 50.0;

    return baseSpacing + (scale * spacingPer50px);
  }
}

class interestAndGoals extends StatefulWidget {
  const interestAndGoals({super.key});

  @override
  State<interestAndGoals> createState() => _interestAndGoalsState();
}

class _interestAndGoalsState extends State<interestAndGoals> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomTitleText(
                title: "What gives me joy",
                color: AppColors.primaryColor,
                padding: EdgeInsets.only(bottom: 8.0, top: 8.0),
              ),
              Container(
                width: 180.w,
                height: 140.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      // Adjust shadow color
                      blurRadius: 1,
                      // Spread of blur
                      spreadRadius: 1,
                      // Spread of shadow
                      offset: Offset(2, 2), // X and Y offset
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Family Time",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Skating",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Reading",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Gardening",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => JoySelectionScreen()));
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.add,
                              size: 15,
                              color: AppColors.primaryColor,
                            ),
                            CustomText(
                              text: "Add",
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primaryColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomTitleText(
                title: "Stressors",
                color: AppColors.primaryColor,
                padding: EdgeInsets.only(bottom: 8.0, top: 8.0),
              ),
              Container(
                width: 180.w,
                height: 140.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      // Adjust shadow color
                      blurRadius: 1,
                      // Spread of blur
                      spreadRadius: 1,
                      // Spread of shadow
                      offset: Offset(2, 2), // X and Y offset
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Family",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "politics",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Relationships",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: CustomText(
                          text: "Chronic lllness",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => JoySelectionScreen()));
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.add,
                              size: 15,
                              color: AppColors.primaryColor,
                            ),
                            CustomText(
                              text: "Add",
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primaryColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
