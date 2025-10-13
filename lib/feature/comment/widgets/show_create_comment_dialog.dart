// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:stress_rant/feature/comment/controller/create_comment_controller.dart';
// import 'package:stress_rant/feature/home/controller/fetch_post_controller.dart';
//
// void showCreateCommentDialog(BuildContext context, String postId) {
//   Get.dialog(
//     Material(
//       color: Colors.transparent,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: GetBuilder<CreateCommentController>(
//           init: CreateCommentController(),
//           builder: (controller) {
//             return Row(
//               children: [
//                 // Text Field
//                 Expanded(
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Theme.of(context).colorScheme.surface,
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 8,
//                           spreadRadius: 1,
//                         ),
//                       ],
//                     ),
//                     child: TextField(
//                       controller: controller.commentController,
//                       decoration: InputDecoration(
//                         hintText: "Write your comment...",
//                         contentPadding: const EdgeInsets.symmetric(
//                             vertical: 14, horizontal: 16),
//                         border: InputBorder.none,
//                         filled: true,
//                         fillColor: Colors.transparent,
//                       ),
//                       maxLines: 3,
//                       minLines: 1,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//
//                 // Send Button
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Theme.of(context).colorScheme.primary,
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         blurRadius: 8,
//                         spreadRadius: 1,
//                       ),
//                     ],
//                   ),
//                   child: controller.isLoading
//                       ? const Padding(
//                     padding: EdgeInsets.all(12),
//                     child: SizedBox(
//                       height: 20,
//                       width: 20,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                         color: Colors.white,
//                       ),
//                     ),
//                   )
//                       : IconButton(
//                     onPressed: () {
//                       final _controller = Get.find<FetchPostController>();
//                       if (controller.commentController.text.trim().isNotEmpty) {
//                         controller.createComment(
//                           postId: postId,
//                           onSuccess: () {
//                             _controller.fetchProfileDetails();
//                             Get.back();
//                           },
//                         );
//                       } else {
//                         Get.snackbar(
//                           "Error",
//                           "Comment cannot be empty",
//                           snackPosition: SnackPosition.BOTTOM,
//                         );
//                       }
//                     },
//                     icon: Icon(
//                       Icons.send_rounded,
//                       color: Theme.of(context).colorScheme.onPrimary,
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     ),
//   );
// }