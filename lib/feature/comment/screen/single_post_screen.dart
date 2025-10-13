// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:stress_rant/core/components/custom_text.dart';
// import 'package:stress_rant/core/utils/app_colors.dart';
// import 'package:stress_rant/feature/comment/controller/single_postCOntroller.dart';
// import 'package:stress_rant/feature/comment/widgets/comment_card.dart';
//
// class SinglePostScreen extends StatelessWidget {
//   final String postId;
//
//   const SinglePostScreen({super.key, required this.postId});
//
//   @override
//   Widget build(BuildContext context) {
//     final SinglePostController controller = Get.put(SinglePostController());
//     controller.fetchSinglePost(postId);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const CustomText(
//           text: 'Post Details',
//           fontSize: 20,
//           fontWeight: FontWeight.w600, color: null,
//         ),
//         backgroundColor: AppColors.primaryColor,
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         if (controller.errorMessage.isNotEmpty) {
//           return Center(child: Text(controller.errorMessage.value));
//         }
//         if (controller.post.value == null) {
//           return const Center(child: Text('No post found'));
//         }
//
//         final post = controller.post.value!;
//         return SingleChildScrollView(
//           padding: EdgeInsets.all(16.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Post details
//               CustomText(
//                 text: post.title ?? '',
//                 fontSize: 20.sp,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//               SizedBox(height: 8.h),
//               CustomText(
//                 text: post.description ?? '',
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w400,
//                 color: Colors.black.withOpacity(0.6),
//               ),
//               SizedBox(height: 16.h),
//               CustomText(
//                 text: 'Comments (${post.comment?.length ?? 0})',
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.w500, color: null,
//               ),
//               SizedBox(height: 8.h),
//               // Comment list
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: post.comment?.length ?? 0,
//                 itemBuilder: (context, index) {
//                   final comment = post.comment![index];
//                   return CommentCard(comment: comment, postId: postId, post: null,);
//                 },
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }