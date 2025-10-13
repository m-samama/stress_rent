import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/components/custom_text.dart';
import '../../../core/utils/app_colors.dart';
import '../controller/change_home_controller.dart';
import '../model/post_response.dart';

class PostCard extends StatelessWidget {
  final Post post;
  final String? dateTime;

  const PostCard({super.key, required this.post, this.dateTime});

  @override
  Widget build(BuildContext context) {
    final changeHomeController = Get.find<ChangeHomeController>();

    return Padding(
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
                            text: "",
                              // text: post.user?.username,
                              textDecoration: TextDecoration.underline,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffABDAE2)),
                          SizedBox(width: 10,),
                          Icon(
                            size: 19,
                            Icons.share,
                            color: AppColors.primaryColor,
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h,),
                      //* If you need the below code just uncomment it and use it
                      //! Do not remove the comment code
                      // Align(
                      //   alignment: AlignmentDirectional.centerStart,
                      //   child: CustomText(
                      //     text: "Did Isla really do that to Grim?",
                      //     fontSize: 18.sp,
                      //     fontWeight: FontWeight.w400,
                      //     color: Color(0xff000000),
                      //   ),
                      // ),
                      // SizedBox(height: 6.h,),

                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: CustomText(
                          text: post.title,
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
                    Row(
                      children: [
                        CustomText(
                          text: "",
                          // text: "${post.comment?.length}",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                        SizedBox(
                          width: 6.w,
                        ),
                        GestureDetector(
                          onTap: (){
                            changeHomeController.updateIndex(1);
                          },
                          child: Image.asset(
                            "assets/icons/post_reply.png",
                            height: 20,
                            width: 26,
                          ),
                        ),
                      ],
                    ),
                    CustomText(
                      text: dateTime,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff000000).withValues(alpha: 0.6),
                    ),
                  ],
                ),
              ],
            ),
          ),

          //* Banner
          // Positioned(
          //   top: 6,
          //   left: 8,
          //   child: Image.network(post.iconStyle ?? "https://stress-rent.vercel.app/uploads/1746176121201-image%2047.png",height: 34.h, width: 34.w,),
          // ),
        ],
      ),
    );
  }
}
