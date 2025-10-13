import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/feature/home/widgets/reply.dart';
import '../../../core/components/custom_text.dart';
import '../controller/change_home_controller.dart';

class CommentDetailScreen extends StatelessWidget {
  CommentDetailScreen({super.key});

  final changeHomeController = Get.find<ChangeHomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF0F9FF),
      body: RefreshIndicator(
        onRefresh: () async {
          debugPrint("You just swiped! Want to implement some action? Do it..");
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              //* App Bar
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
                            height: 74.h,
                            fit: BoxFit.cover,
                          ),
                          GestureDetector(
                            onTap: () {
                              changeHomeController.updateIndex(1);
                            },
                            child: Image.asset(
                              "assets/icons/search_icon.png",
                              height: 25.h,
                              width: 25.w,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 16.h,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        changeHomeController.updateIndex(0);
                      },
                      child: Icon(Icons.arrow_back_ios_sharp),
                    ),
                    Row(
                      children: [
                        Image.asset("assets/icons/tune.png", width: 19.58.w, height: 20.18.h,),
                        SizedBox(width: 16.h,),
                        Image.asset("assets/icons/up_down.png", width: 18.16.w, height: 19.58.h,),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 16.h,
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.only(right: 16, left: 16, bottom: 8, top: 8),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 32.0, bottom: 16),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                        text: "hp990",
                                        textDecoration: TextDecoration.underline,
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffABDAE2)),
                                    SizedBox(width: 10,),
                                    CustomText(
                                      text: "3m",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xff000000).withValues(alpha: 0.6),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 6.h,),

                                Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: CustomText(
                                    text: "MIL overstepping is pushing my limit",
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff000000),
                                  ),
                                ),
                                SizedBox(height: 6.h,),

                                Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: CustomText(
                                    text: "I feel like I could go on and on,  I feel like my boundaries are constantly being pushed. I am so tired.",
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff000000).withValues(alpha: 0.6),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(),
                              Row(
                                children: [
                                  CustomText(
                                    text: "3",
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff000000),
                                  ),
                                  SizedBox(
                                    width: 6.w,
                                  ),
                                  GestureDetector(
                                    onTap: (){

                                    },
                                    child: Image.asset(
                                      "assets/icons/post_reply.png",
                                      height: 20,
                                      width: 26,
                                    ),
                                  ),

                                  SizedBox(
                                    width: 6.w,
                                  ),

                                  Icon(
                                    size: 19,
                                    Icons.share,
                                    color: AppColors.primaryColor,
                                  ),

                                  SizedBox(
                                    width: 6.w,
                                  ),

                                  Icon(
                                    size: 22,
                                    Icons.reply,
                                    color: AppColors.primaryColor,
                                  ),
                                ],
                              ),
                            ],
                          ),

                          //* Available Replies
                          Divider(color: Color(0xff000000).withValues(alpha: 0.20),),

                          Reply(userName: "userName", comment: "comment", commentCount: "12", chapter: "chapter", chapterCreatedTime: "16h")
                        ],
                      ),
                    ),

                    //* Banner
                    Positioned(
                      top: 6,
                      left: 8,
                      child: Image.asset("assets/image/post_image_2.png",height: 34.h, width: 34.w,),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 105,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
