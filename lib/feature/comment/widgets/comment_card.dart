// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:stress_rant/core/components/custom_text.dart';
// import 'package:stress_rant/core/utils/app_colors.dart';
// import 'package:stress_rant/feature/comment/controller/single_postCOntroller.dart';
// import 'package:stress_rant/feature/comment/widgets/show_create_comment_dialog.dart';
// import 'package:stress_rant/feature/explore/model/single_stressor_response.dart';
//
// class CommentCard extends StatelessWidget {
//   final Comment comment;
//   final Post post;
//   final String postId;
//
//   const CommentCard({
//     super.key,
//     required this.comment,
//     required this.postId,
//     required this.post,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final SinglePostController singlePostController = Get.find<SinglePostController>();
//
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 8.h),
//       child: Container(
//         padding: EdgeInsets.all(12.w),
//         decoration: BoxDecoration(
//           color: Colors.grey[100],
//           borderRadius: BorderRadius.circular(8.r),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Comment header
//             Row(
//               children: [
//                 CustomText(
//                   text: post.user.username,
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.w500,
//                   color: AppColors.primaryColor,
//                 ),
//                 const Spacer(),
//                 GestureDetector(
//                   onTap: () {
//                     showCreateCommentDialog(context, postId);
//                   },
//                   child: Image.asset(
//                     "assets/icons/post_reply.png",
//                     height: 20.h,
//                     width: 26.w,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 8.h),
//             // Comment content
//             CustomText(
//               text: comment.content ?? 'No content', // Ensure the content is displayed
//               fontSize: 14.sp,
//               fontWeight: FontWeight.w400,
//               color: Colors.black.withOpacity(0.8),
//             ),
//             // Replies
//             if (comment.replies != null && comment.replies!.isNotEmpty) ...[
//               SizedBox(height: 8.h),
//               CustomText(
//                 text: 'Replies (${comment.replies!.length})',
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w500,
//                 color: AppColors.primaryColor,
//               ),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: comment.replies!.length,
//                 itemBuilder: (context, index) {
//                   final reply = comment.replies![index];
//                   return Padding(
//                     padding: EdgeInsets.only(left: 16.w, top: 8.h),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CustomText(
//                           text: reply.user?.username ?? 'Unknown',
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w500,
//                           color: AppColors.primaryColor,
//                         ),
//                         SizedBox(height: 4.h),
//                         CustomText(
//                           text: reply.content ?? '',
//                           fontSize: 13.sp,
//                           fontWeight: FontWeight.w400,
//                           color: Colors.black.withOpacity(0.6),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }
