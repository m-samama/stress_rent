import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
import 'package:stress_rant/feature/home/controller/comments_controller.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/home/screens/post_cart_detail.dart';
import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';
import '../../../core/components/custom_text.dart';
import '../controller/change_explore_controller.dart';
import '../controller/fetch_single_stressor_controller.dart';

class ExploreDetailScreen extends StatefulWidget {
  const ExploreDetailScreen({super.key});

  @override
  State<ExploreDetailScreen> createState() => _ExploreDetailScreenState();
}

class _ExploreDetailScreenState extends State<ExploreDetailScreen> {
  // final changeExploreController = Get.find<ChangeExploreController>();

  // final changeHomeController = Get.put(ChangeHomeController());
  // final changecpmmentsController = Get.put(FetchPostCommentsController());
  // final fetchSingleStressorController =
  //     Get.put(FetchSingleStressorController());
  final changeExploreController = Get.find<ChangeExploreController>();
  final changeHomeController = Get.find<ChangeHomeController>();
  final changecpmmentsController = Get.put(FetchPostCommentsController());
  final fetchSingleStressorController =
      Get.put(FetchSingleStressorController());

  @override
  void initState() {
    super.initState();

    ///  API call sirf ek dafa
    final selectedId = changeExploreController.selectedStressorId.value;
    if (selectedId.isNotEmpty) {
      fetchSingleStressorController.fetchSingleStressorDetails(selectedId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsiveHelper = ResponsiveHelper(context);

    return Container(
        color: const Color(0xffF0F9FF),
        child: Column(
          children: [
            AppBar(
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
                        SizedBox(width: 8.w),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);

                            Future.delayed(const Duration(milliseconds: 100),
                                () {
                              final changeExploreController =
                                  Get.find<ChangeExploreController>();
                              changeExploreController.updateIndex(1);
                            });
                          },
                          child: Image.asset(
                            "assets/icons/search_icon.png",
                            height: 26.h,
                            width: 26.w,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                if (fetchSingleStressorController.isLoading.value) {
                  return const Center(child: PostShimmerLoader());
                }

                final data = fetchSingleStressorController.postResponse.value;
                if (data == null || data.data == null || data.data!.isEmpty) {
                  return const Center(
                    child: Center(
                      child: Text(
                        "No posts found for this stressor",
                        style: TextStyle(
                          color: Colors.black,
                          decoration: TextDecoration.none,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }

                final posts = data.data!;
                final stressorName =
                    changeExploreController.selectedTitle.value;

                return SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),

                      /// Header Row
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () => Get.back(),
                              child: const Icon(Icons.arrow_back_ios_outlined),
                            ),
                            Expanded(
                              child: Center(
                                child: CustomText(
                                  text: stressorName.isNotEmpty
                                      ? stressorName
                                      : "Explore Detail",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff000000),
                                ),
                              ),
                            ),
                            // Row(
                            //   children: [
                            //     Image.asset(
                            //       "assets/icons/tune.png",
                            //       width: 19.58.w,
                            //       height: 20.18.h,
                            //     ),
                            //     SizedBox(width: 16.h),
                            //     Image.asset(
                            //       "assets/icons/up_down.png",
                            //       width: 18.16.w,
                            //       height: 19.58.h,
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                      ),

                      // SizedBox(height: 16.h),

                      /// Posts list
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: posts.length,
                        itemBuilder: (context, index) {
                          final post = posts[index];
                          return PostCard(
                              postId: post.id ?? "",
                              username: post.username ?? "Unknown",
                              title: post.title ?? "",
                              snippet: post.content ?? "",
                              comments: post.commentsCount ?? 0,
                              // postedAt: post.createdAt ?? "",
                              postedAt: post.createdAtRelative ?? "Just now",
                              emoji: post.userStressLevel?.emoji ??
                                  "assets/image/default.png");
                        },
                      ),

                      SizedBox(height: 100.h),
                    ],
                  ),
                );
              }),
            )
          ],
        ));
  }
}

class PostCard extends StatefulWidget {
  final String postId;
  final String username;
  final String title;
  final String snippet;
  final int comments;
  final String postedAt;
  // final String avatar;
  final String emoji;

  const PostCard({
    super.key,
    required this.postId,
    required this.username,
    required this.title,
    required this.snippet,
    required this.comments,
    required this.postedAt,
    // required this.avatar,
    required this.emoji,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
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
    final reply = _controller.text.trim();
    if (reply.isEmpty) return;

    await createCommentController.createComment(
      postId: widget.postId,
      content: reply,
    );

    _controller.clear();
    setState(() => _showInput = false);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PostCartDetail(postId: widget.postId),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Username + Share Icon
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: widget.username,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xffABDAE2),
                        ),
                        Icon(
                          Icons.share,
                          size: 19,
                          color: AppColors.primaryColor,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 4.h),

                  /// Post Title
                  Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment
                          .center, // 👈 Column ke andar center
                      children: [
                        Text(
                          widget.title,
                          textAlign:
                              TextAlign.center, // 👈 text center horizontally
                          style: TextStyle(
                            decoration: TextDecoration.none,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w400,
                            color:
                                const Color(0xff000000).withValues(alpha: 0.6),
                          ),
                        ),
                        gapH4,
                        Text(
                          widget.snippet,
                          textAlign:
                              TextAlign.center, // 👈 text center horizontally
                          style: TextStyle(
                            decoration: TextDecoration.none,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w400,
                            color:
                                const Color(0xff000000).withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //   CustomText(
                  //   align: TextAlign.center,
                  //   txt: post.content ?? "",
                  //   fontSize: 14.sp,
                  //   color: Colors.black54,
                  // ),

                  SizedBox(height: 15.h),

                  /// Comments + Time + Reply Icon
                  Row(
                    children: [
                      CustomText(
                        text: "${widget.comments}",
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff000000),
                      ),
                      SizedBox(width: 6.w),
                      GestureDetector(
                        onTap: _toggleInput,
                        child: Image.asset(
                          "assets/icons/post_reply.png",
                          height: 20,
                          width: 26,
                        ),
                      ),
                      const Spacer(),
                      Image.asset(
                        'assets/image/Vector (1).png',
                        width: 12,
                        height: 12,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        widget.postedAt, // direct from backend
                        style:
                            const TextStyle(
                              decoration: TextDecoration.none,
                              fontSize: 12, color: Colors.grey),
                      ),
                      // CustomText(
                      //   text: widget.postedAt,
                      //   fontSize: 14.sp,
                      //   fontWeight: FontWeight.w400,
                      //   color: const Color(0xff000000).withValues(alpha: 0.6),
                      // ),
                    ],
                  ),

                  /// Input Field (Toggle)
                  if (_showInput) ...[
                    const SizedBox(height: 10),
                    Obx(() {
                      final loading = createCommentController.isLoading.value;
                      return TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: 'write a Comment.....',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          suffixIcon: loading
                              ? const Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : IconButton(
                                  icon: const Icon(Icons.send),
                                  onPressed: _sendComment,
                                ),
                        ),
                      );
                    }),
                  ],
                ],
              ),
            ),

            /// Avatar (left corner)
            Positioned(
              top: 6,
              left: 0,
              child: widget.emoji.startsWith('http')
                  ? Image.network(
                      widget.emoji,
                      width: 25,
                      height: 25,
                      fit: BoxFit.fill,
                      errorBuilder: (_, __, ___) => Image.asset(
                        "assets/image/default.png",
                        width: 25,
                        height: 25,
                      ),
                    )
                  : Image.asset(
                      widget.emoji,
                      width: 25,
                      height: 25,
                      fit: BoxFit.fill,
                    ),

              // CircleAvatar(
              //   backgroundImage: NetworkImage(widget.emoji??""),
              //   radius: 15.r,
              //   backgroundColor: Colors.transparent,
              // ),
            ),
          ],
        ),
      ),
    );
  }
}
