import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/components/custom_text.dart';
import '../../../../core/utils/app_colors.dart';

class Reply extends StatelessWidget {
  const Reply(
      {super.key,
        required this.userName,
        required this.comment,
        required this.commentCount,
        required this.chapter,
        required this.chapterCreatedTime,
        this.chapterBannerText,
        this.index
      }
  );

  final String userName;
  final String comment;
  final int? index;
  final String commentCount;
  final String chapter;
  final String? chapterBannerText;
  final String chapterCreatedTime;


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.only(left: 16, bottom: 8, top: 8),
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
                            text: "Scherriw777",
                            textDecoration: TextDecoration.underline,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColor),
                        SizedBox(width: 10,),
                        CustomText(
                          text: chapterCreatedTime ?? "3m",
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
                        text: "Distance helps",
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
                      Icon(
                        Icons.share,
                        color: AppColors.primaryColor,
                      ),
                      SizedBox(
                        width: 16.w,
                      ),
                      GestureDetector(
                        onTap: (){
                         //* Show Dialog
                        },
                        child: Icon(
                          Icons.reply_outlined,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),


        Positioned(
          top: 6,
          left: 8,
          child: Image.asset("assets/image/post_image_3.png",height: 34.h, width: 34.w,),
        ),
      ],
    );
  }
}
