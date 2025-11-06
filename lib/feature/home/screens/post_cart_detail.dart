import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/common_widgets/custom_text.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
import 'package:stress_rant/feature/home/controller/comments_controller.dart';
import 'package:stress_rant/feature/home/model/comments_modal.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';

// import 'package:timeago/timeago.dart' as timeago;

class PostCartDetail extends StatefulWidget {
  final String postId;
  const PostCartDetail({super.key, required this.postId});

  @override
  State<PostCartDetail> createState() => _PostCartDetailState();
}

class _PostCartDetailState extends State<PostCartDetail> {
  final FetchPostCommentsController controller =
      Get.put(FetchPostCommentsController());
  final changeHomeController = Get.put(ChangeHomeController());
  final CreateCommentreplyController createCommentreplyController =
      Get.put(CreateCommentreplyController());

  //  Track reply field open state for each comment
  final RxMap<String, bool> showReplyFieldMap = <String, bool>{}.obs;
  final Map<String, TextEditingController> replyControllers = {};

  @override
  void initState() {
    super.initState();
    controller.fetchPostComments(widget.postId);
  }

  @override
  void dispose() {
    for (final c in replyControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  bool _showInput = false;
  final TextEditingController _controller = TextEditingController();
  // final CreateCommentController _createCommentController =
  //     Get.put(CreateCommentController());

  void _toggleInput() {
    setState(() {
      _showInput = !_showInput;
    });
  }

  final CreateCommentController createCommentController =
      Get.put(CreateCommentController());

  Future<void> _sendComment() async {
    final comment = _controller.text.trim();
    if (comment.isEmpty) return;

    //  Just await it (don’t assign to a variable)
    await createCommentController.createComment(
      postId: widget.postId,
      content: comment,
    );

    //  Clear and refresh after success
    _controller.clear();
    setState(() => _showInput = false);
    controller.fetchPostComments(widget.postId);
  }

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        titleSpacing: 16,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              "assets/image/stress_rant_home.png",
              width: 136.w,
              height: responsiveHelper.responsiveHeight(),
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.only(top: 30.h),
              child: Row(
                children: [
                  // GestureDetector(
                  //   onTap: () {
                  //     changeHomeController.updateIndex(1);
                  //   },
                  //   child: Image.asset(
                  //     "assets/image/Nyleena Bio (1) 1.png",
                  //     height: 50.h,
                  //     width: 50.w,
                  //   ),
                  // ),
                  // SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => Notificationpost()),
                      );
                    },
                    child: Image.asset(
                      "assets/image/bell.png",
                      height: 35.h,
                      width: 35.w,
                    ),
                  ),
                  // SizedBox(width: 8.w),
                  // GestureDetector(
                  //   onTap: () {
                  //     changeHomeController.updateIndex(1);
                  //   },
                  //   child: Image.asset(
                  //     "assets/icons/search_icon.png",
                  //     height: 26.h,
                  //     width: 26.w,
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const PostShimmerLoader();
          }

          final resp = controller.response.value;
          if (resp == null || resp.data == null || resp.data!.post == null) {
            return const Center(
                child: Text(
              "No data available",
              style: TextStyle(
                color: Colors.black,
                decoration: TextDecoration.none,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ));
          }

          final post = resp.data!.post!;
          final comments = resp.data!.comments;

          return Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        // onTap: () {
                        //   final profileController =
                        //       Get.find<ChangeProfileController>();
                        //   profileController.updateIndex(0);
                        // },
                        child: Image.asset('assets/image/arrownon.png',
                            width: 18, height: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Center(
                          child: CustomText(
                            txt: post.stressorName ?? "Post Detail",
                            fontSize: 16.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // Row(
                      //   children: [
                      //     Image.asset('assets/image/Vector (3).png',
                      //         width: 20, height: 20),
                      //     const SizedBox(width: 12),
                      //     Image.asset('assets/image/Vector (2).png',
                      //         width: 20, height: 20),
                      //   ],
                      // ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xffE0F0F5)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// --- Main Post Section ---
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                (post.userStressLevel?.emoji != null &&
                                        post.userStressLevel!.emoji!.isNotEmpty)
                                    ? (post.userStressLevel!.emoji!
                                            .startsWith("http")
                                        ? Image.network(
                                            post.userStressLevel!.emoji!,
                                            width: 25,
                                            height: 25,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                Image.asset(
                                              "assets/image/default.png",
                                              width: 25,
                                              height: 25,
                                              fit: BoxFit.cover,
                                            ),
                                          )
                                        : Container(
                                            width: 32,
                                            height: 32,
                                            color: Colors.white,
                                            alignment: Alignment.center,
                                            child: Text(
                                              post.userStressLevel!.emoji ??
                                                  "unknown",
                                              style: const TextStyle(
                                                fontSize: 22,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ))
                                    : Image.asset(
                                        "assets/image/default.png",
                                        width: 25,
                                        height: 25,
                                        fit: BoxFit.cover,
                                      ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Text(
                                    post.username ?? "Unknown",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryColordark,
                                    ),
                                  ),
                                ),
                                Image.asset('assets/image/Vector.png',
                                    width: 15, height: 15),
                              ],
                            ),
                            SizedBox(height: 6.h),
                            // CustomText(
                            //   align: TextAlign.center,
                            //   txt: post.title ?? "",
                            //   fontSize: 15.sp,
                            //   color: Colors.black,
                            //   fontWeight: FontWeight.w400,
                            // ),
                            // gapH4,
                            CustomText(
                              align: TextAlign.center,
                              txt: post.content ?? "",
                              fontSize: 15.sp,
                              color: Colors.black54,
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                Text("${post.commentsCount ?? 0}",
                                    style: TextStyle(
                                        fontSize: 12.sp, color: Colors.black)),
                                SizedBox(width: 4.w),
                                Image.asset(
                                  "assets/icons/post_reply.png",
                                  height: 20,
                                  width: 26,
                                ),
                                // GestureDetector(
                                //   onTap: _toggleInput,
                                //   child: Image.asset(
                                //     "assets/icons/post_reply.png",
                                //     height: 20,
                                //     width: 26,
                                //   ),
                                // ),
                                const Spacer(),

                                GestureDetector(
                                  onTap: _toggleInput,
                                  child: Image.asset(
                                    "assets/image/Vectorshare.png",
                                    width: 15,
                                    height: 15,
                                  ),
                                ),

                                // Image.asset('assets/image/Vectorshare.png',
                                //     width: 15, height: 15),
                                SizedBox(width: 4.w),
                                Image.asset('assets/image/Vector (1).png',
                                    width: 12, height: 12),
                                SizedBox(width: 4.w),
                                Text(
                                  post.createdAtRelative ??
                                      "Just now", // ✅ backend ka relative time
                                  style: TextStyle(
                                      fontSize: 12.sp, color: Colors.black54),
                                ),

                                // Text(
                                //   _formatTimeAgo(post.createdAt),
                                //   style: TextStyle(
                                //       fontSize: 12.sp, color: Colors.black54),
                                // ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      /// Input Field (Toggle)
                      if (_showInput) ...[
                        const SizedBox(height: 10),
                        Obx(() {
                          final loading =
                              createCommentController.isLoading.value;
                          return TextField(
                            controller: _controller,
                            decoration: InputDecoration(
                              hintText: 'write a Comment.....',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                    color: AppColors.primaryColordark),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                    color: AppColors.primaryColordark,
                                    width: 1.5),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: AppColors.primaryColordark,
                                  width: 2,
                                ),
                              ),
                              suffixIcon: loading
                                  ? const Padding(
                                      padding: EdgeInsets.all(12.0),
                                      child: CircularProgressIndicator(
                                          color: AppColors.primaryColordark,
                                          strokeWidth: 2),
                                    )
                                  : IconButton(
                                      icon: const Icon(Icons.send),
                                      onPressed: _sendComment,
                                    ),
                            ),
                          );
                        }),
                      ],

                      const Divider(height: 1, color: Color(0xffE0F0F5)),

                      /// --- Comments + Replies ---
                      ...comments.map((c) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _commentRow(c, isReply: false),
                            if (c.replies.isNotEmpty)
                              ...c.replies
                                  .map((r) => _commentRow(r, isReply: true))
                                  .toList(),
                          ],
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _commentRow(CommentModel c, {bool isReply = false}) {
    final CommentLikeController likeController =
        Get.put(CommentLikeController());

    replyControllers.putIfAbsent(c.id ?? '', () => TextEditingController());
    final replyController = replyControllers[c.id ?? '']!;
    final isVisible = showReplyFieldMap[c.id ?? ''] ?? false;

    return Obx(() {
      final visible = showReplyFieldMap[c.id ?? ''] ?? false;

      final liked = likeController.likedMap[c.id ?? ''] ?? c.userLiked ?? false;
      final disliked =
          likeController.dislikedMap[c.id ?? ''] ?? c.userDisliked ?? false;

      final likeCount =
          likeController.likeCountMap[c.id ?? ''] ?? c.likesCount ?? 0;
      final dislikeCount =
          likeController.dislikeCountMap[c.id ?? ''] ?? c.dislikesCount ?? 0;

      return Container(
        padding: EdgeInsets.fromLTRB(isReply ? 36 : 12, 10, 12, 10),
        decoration: const BoxDecoration(
          border:
              Border(bottom: BorderSide(color: Color(0xffE0F0F5), width: 1)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            (c.userStressLevel?.emoji != null &&
                    c.userStressLevel!.emoji!.isNotEmpty)
                ? (c.userStressLevel!.emoji!.startsWith("http")
                    ? Image.network(
                        c.userStressLevel!.emoji!,
                        width: 25,
                        height: 25,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Image.asset(
                          "assets/image/default.png",
                          width: 25,
                          height: 25,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Container(
                        width: 32,
                        height: 32,
                        color: Colors.white,
                        alignment: Alignment.center,
                        child: Text(
                          c.userStressLevel!.emoji ?? "unknown",
                          style: const TextStyle(
                            fontSize: 22,
                            color: Colors.black,
                          ),
                        ),
                      ))
                : Image.asset(
                    "assets/image/default.png",
                    width: 25,
                    height: 25,
                    fit: BoxFit.cover,
                  ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Username + Time
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          c.username ?? "User",
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryColordark,
                          ),
                        ),
                      ),
                      Text(
                        c.createdAtRelative ??
                            "Just now", // ✅ backend ka relative time
                        style:
                            TextStyle(fontSize: 12.sp, color: Colors.black54),
                      ),
                      // Text(_formatTimeAgo(c.createdAt),
                      //     style: TextStyle(
                      //         fontSize: 12.sp, color: Colors.black54)),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Comment text
                  Text(
                    c.content ?? "",
                    style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                  ),

                  const SizedBox(height: 6),

                  // --- Like / Dislike Row ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      //  Like button
                      GestureDetector(
                        onTap: () async {
                          await likeController.toggleLike(
                            postId: c.postId ?? '',
                            commentId: c.id ?? '',
                            currentLikes: likeCount,
                            currentDislikes: dislikeCount,
                          );
                        },
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/image/Iconup.png',
                              width: 20,
                              height: 20,
                              color: liked
                                  ? AppColors.primaryColor
                                  : Colors.black54,
                            ),
                            SizedBox(width: 4.w),
                            Text("$likeCount",
                                style: TextStyle(
                                    fontSize: 10.sp, color: Colors.black54)),
                          ],
                        ),
                      ),

                      gapW20,

                      // Dislike button (same API)

                      GestureDetector(
                        onTap: () async {
                          await likeController.toggleDislike(
                            postId: c.postId ?? '',
                            commentId: c.id ?? '',
                            currentLikes: likeCount,
                            currentDislikes: dislikeCount,
                          );
                        },
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/image/Icondown.png',
                              width: 20,
                              height: 20,
                              color:
                                  disliked ? Colors.redAccent : Colors.black54,
                            ),
                            SizedBox(width: 4.w),
                            Text("$dislikeCount",
                                style: TextStyle(
                                    fontSize: 10.sp, color: Colors.black54)),
                          ],
                        ),
                      ),

                      SizedBox(width: 12.w),

                      // Comment icon
                      Image.asset('assets/image/Vector.png',
                          width: 15, height: 15),
                      SizedBox(width: 12.w),

                      // ↩ Reply toggle
                      if (!isReply)
                        GestureDetector(
                          onTap: () {
                            showReplyFieldMap[c.id ?? ''] = !visible;
                          },
                          child: Image.asset(
                            'assets/image/Vectorshare.png',
                            width: 15,
                            height: 15,
                          ),
                        ),
                    ],
                  ),

                  if (visible) ...[
                    const SizedBox(height: 10),
                    TextField(
                      controller: replyController,
                      style: TextStyle(fontSize: 13.sp),
                      decoration: InputDecoration(
                        hintText: 'write a reply.....',
                        hintStyle:
                            TextStyle(fontSize: 13.sp, color: Colors.grey[500]),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: AppColors.primaryColordark),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              color: AppColors.primaryColordark, width: 1.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: AppColors.primaryColordark,
                            width: 2,
                          ),
                        ),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.send,
                              color: AppColors.primaryColor),
                          onPressed: () async {
                            final reply = replyController.text.trim();
                            if (reply.isNotEmpty) {
                              final success = await createCommentreplyController
                                  .createreply(
                                postId: c.postId ?? '',
                                content: reply,
                                parentId: c.id,
                              );
                              if (success) {
                                replyController.clear();
                                showReplyFieldMap[c.id ?? ''] = false;
                                controller.fetchPostComments(c.postId ?? '');
                              }
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  // String _formatTimeAgo(String? dateString) {
  //   if (dateString == null || dateString.isEmpty) return '';
  //   try {
  //     final dateTime = DateTime.parse(dateString).toLocal();
  //     final diff = DateTime.now().difference(dateTime);
  //     if (diff.inMinutes < 60) return '${diff.inMinutes}m';
  //     if (diff.inHours < 24) return '${diff.inHours}h';
  //     if (diff.inDays < 7) return '${diff.inDays}d';
  //     return timeago.format(dateTime);
  //   } catch (e) {
  //     return '';
  //   }
  // }
}
