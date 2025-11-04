import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stress_rant/core/components/custom_button.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/bottom_nav/controller/bottom_nav_controller.dart';
import 'package:stress_rant/feature/profile/controller/update_stress_controller.dart';
import 'package:stress_rant/feature/profile/screens/add.dart';
import 'package:stress_rant/feature/profile/screens/profile_screen.dart';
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

class EditProfile extends StatefulWidget {
  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final navController = Get.find<BottomNavController>();
  @override
  void initState() {
    super.initState();
    final fetchProfile = Get.find<FetchProfileController>();

    ever(fetchProfile.profileResponse, (profile) {
      if (profile != null) {
        usernameController.text = profile.username ?? '';
        // postController.text = profile.latestPost ?? '';
        bioController.text = profile.bio ?? '';
        setState(() {});
      }
    });

    final profile = fetchProfile.profileResponse.value;
    if (profile != null) {
      usernameController.text = profile.username ?? '';
      // postController.text = profile.latestPost ?? '';
      bioController.text = profile.bio ?? '';
    }
  }

  Future<File?> pickImageFromGallery() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? picked = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80, // compression for faster upload
      );
      if (picked != null) {
        return File(picked.path);
      } else {
        Get.snackbar("Cancelled", "No image selected");
        return null;
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to pick image: $e");
      return null;
    }
  }

  final progressController = Get.find<ProgressController>();
  final controller = Get.find<ChangeProfileController>();
  final profileController = Get.find<ProfileController>();
  final iconController = Get.find<IconStyleDropdownController>();
  final barController = Get.put(BarController());

  //////////////////////////////////////////////////
  final fetchProfile = Get.put(FetchProfileController());

  final fetchIcons = Get.put(StressorIconController());

  /////////////////////EDIT PROFILE CONTROLLER UPDATE API////////////////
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
                                  controller.updateIndex(2);
                                },
                                child: Row(
                                  children: [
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

                  Stack(
                    children: [
                      GetX<UploadCoverController>(
                        init: UploadCoverController(),
                        builder: (coverCtrl) {
                          final fetchProfile =
                              Get.find<FetchProfileController>();
                          final profile = fetchProfile.profileResponse.value;

                          //  Decide which image to show
                          final coverToShow =
                              coverCtrl.coverUrl.value.isNotEmpty
                                  ? coverCtrl.coverUrl.value
                                  : (profile?.cover ??
                                      "assets/image/profile_background.png");

                          return GestureDetector(
                            onTap: () async {
                              File? file = await pickImageFromGallery();
                              if (file != null) {
                                await coverCtrl.uploadCover(file);
                              }
                            },
                            child: Stack(
                              children: [
                                //  Background Cover Image
                                coverToShow.startsWith("http")
                                    ? Image.network(
                                        coverToShow,
                                        height: 200.h,
                                        width: 440.w,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            Image.asset(
                                          "assets/image/profile_background.png",
                                          height: 200.h,
                                          width: 440.w,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : Image.asset(
                                        coverToShow,
                                        height: 200.h,
                                        width: 440.w,
                                        fit: BoxFit.cover,
                                      ),

                                // Loader while uploading
                                if (coverCtrl.isUploading.value)
                                  Container(
                                    height: 200.h,
                                    width: 440.w,
                                    color: Colors.black.withOpacity(0.4),
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                          color: Colors.white),
                                    ),
                                  ),

                                //  Edit button
                                Positioned(
                                  bottom: 10,
                                  right: 10,
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 4,
                                          offset: const Offset(2, 2),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(Icons.edit,
                                        color: Colors.black, size: 18),
                                  ),
                                ),

                                //  Back Button
                                Positioned(
                                  top: 40.h,
                                  left: 16.w,
                                  child: GestureDetector(
                                    onTap: () {
                                      final profileController =
                                          Get.find<ChangeProfileController>();
                                      profileController.updateIndex(0);
                                    },
                                    child: Image.asset(
                                      'assets/image/arrownon.png',
                                      width: 18,
                                      height: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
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
                        // Text(
                        //   "Latest Post",
                        //   style: TextStyle(
                        //       fontWeight: FontWeight.bold, fontSize: 12),
                        // ),
                        // const SizedBox(height: 6),
                        // TextField(
                        //   controller: postController,
                        //   decoration:
                        //       _inputDecoration("Latest Post", Icons.article),
                        // ),
                        // const SizedBox(height: 15),
                        const Text(
                          "Bio",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                        const SizedBox(height: 6),
                        _bioField(),
                      ],
                    ),
                  ),

                  //* Interest & Goals
                  InterestAndGoals(),

                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CustomButton(
                        onTap: () async {
                          final updateCtrl = Get.find<UpdateStressController>();
                          final fetchProfile =
                              Get.find<FetchProfileController>();
                          final uploadAvatar =
                              Get.find<UploadAvatarController>();

                          final currentAvatar = uploadAvatar
                                  .avatarUrl.value.isNotEmpty
                              ? uploadAvatar.avatarUrl.value
                              : (fetchProfile.profileResponse.value?.avatar ??
                                  '');

                          updateCtrl.username.text = usernameController.text;
                          updateCtrl.postController.text = postController.text;
                          updateCtrl.bio.text = bioController.text;
                          updateCtrl.avatar.text = currentAvatar;

                          await updateCtrl.updateStressIconStyle();

                          await fetchProfile.fetchProfileDetails();
                          await Future.delayed(
                              const Duration(milliseconds: 300));

                          // Get.offAll(() => ProfileScreen());
                          final profileController =
                              Get.find<ChangeProfileController>();
                          profileController.updateIndex(0);
                        },
                        text: "Save"),
                  ),

                  gapH64,
                  gapH20,
                ],
              ),

              //* Profile Picture
              Positioned(
                left: 150,
                top: responsiveHelper.responseTop(),
                child: GetX<UploadAvatarController>(
                  init: UploadAvatarController(),
                  builder: (uploadCtrl) {
                    final profile = fetchProfile.profileResponse.value;

                    return GestureDetector(
                      onTap: () async {
                        File? file = await pickImageFromGallery();
                        if (file != null) {
                          await uploadCtrl.uploadAvatar(file);
                        }
                      },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            height: 105.h,
                            width: 105.w,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xffEEF0F8),
                            ),
                            child: ClipOval(
                              child: Builder(
                                builder: (_) {
                                  // 🧠 Priority: uploaded image → profile image → default
                                  final avatarToShow =
                                      uploadCtrl.avatarUrl.value.isNotEmpty
                                          ? uploadCtrl.avatarUrl.value
                                          : (profile?.avatar ?? '');

                                  if (avatarToShow.isNotEmpty) {
                                    return Image.network(
                                      avatarToShow,
                                      fit: BoxFit.cover,
                                      width: 105.w,
                                      height: 105.h,
                                      errorBuilder: (_, __, ___) => Image.asset(
                                        "assets/image/default.png",
                                        width: 105.w,
                                        height: 105.h,
                                        fit: BoxFit.cover,
                                      ),
                                    );
                                  } else {
                                    return Image.asset(
                                      "assets/image/default.png",
                                      width: 105.w,
                                      height: 105.h,
                                      fit: BoxFit.cover,
                                    );
                                  }
                                },
                              ),
                            ),
                          ),

                          // ✏️ Edit Icon (Bottom right corner)
                          Positioned(
                            bottom: 7,
                            right: 7,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 3,
                                    offset: const Offset(1, 2),
                                  ),
                                ],
                              ),
                              padding: EdgeInsets.all(3.w),
                              child: Image.asset(
                                "assets/image/profileedit.png",
                                width: 22.w,
                                height: 22.h,
                              ),
                            ),
                          ),

                          // ⏳ Optional: Loader while uploading
                          if (uploadCtrl.isUploading.value)
                            Container(
                              height: 105.h,
                              width: 105.w,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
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

class InterestAndGoals extends StatefulWidget {
  const InterestAndGoals({super.key});

  @override
  State<InterestAndGoals> createState() => _InterestAndGoalsState();
}

class _InterestAndGoalsState extends State<InterestAndGoals> {
  final fetchProfile = Get.put(FetchProfileController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Obx(() {
        if (fetchProfile.isProfileDetailsAvailable.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final user = fetchProfile.profileResponse.value;
        if (user == null) {
          return const Center(child: Text("No profile data found"));
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomTitleText(
                  title: "What gives me joy",
                  color: AppColors.primaryColor,
                  padding: const EdgeInsets.only(bottom: 8.0, top: 8.0),
                ),
                Container(
                  width: 180.w,
                  height: 180.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 1,
                        spreadRadius: 1,
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  child: user.joyItems != null && user.joyItems!.isNotEmpty
                      ? Column(
                          children: [
                            Expanded(
                              child: ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                itemCount: user.joyItems!.length.clamp(0, 4),
                                itemBuilder: (context, index) {
                                  final joy = user.joyItems![index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: CustomText(
                                            text: joy.name ?? '',
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => JoySelectionScreen(),
                                  ),
                                );
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.add,
                                        size: 15,
                                        color: AppColors.primaryColor),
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
                        )
                      : Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "No joy items found",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          JoySelectionScreen(),
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add,
                                          size: 15,
                                          color: AppColors.primaryColor),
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
                        ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomTitleText(
                  title: "Stressors",
                  color: AppColors.primaryColor,
                  padding: const EdgeInsets.only(bottom: 8.0, top: 8.0),
                ),
                Container(
                  width: 180.w,
                  height: 180.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 1,
                        spreadRadius: 1,
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  child: user.stressors != null && user.stressors!.isNotEmpty
                      ? Column(
                          children: [
                            Expanded(
                              child: ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                itemCount: user.stressors!.length.clamp(0, 4),
                                itemBuilder: (context, index) {
                                  final stress = user.stressors![index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: CustomText(
                                            text: stress.name ?? '',
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        StressorsSelectionScreen(),
                                  ),
                                );
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.add,
                                        size: 15,
                                        color: AppColors.primaryColor),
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
                        )
                      : Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "No stressors found",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          StressorsSelectionScreen(),
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.add,
                                          size: 15,
                                          color: AppColors.primaryColor),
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
                        ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
