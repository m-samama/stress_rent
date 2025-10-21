import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
import 'package:stress_rant/feature/home/controller/comments_controller.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/home/screens/post_cart_detail.dart';
import '../../../core/components/custom_text.dart';
import '../controller/change_explore_controller.dart';
import '../controller/fetch_single_stressor_controller.dart';

class ExploreDetailScreen extends StatefulWidget {
  const ExploreDetailScreen({super.key});

  @override
  State<ExploreDetailScreen> createState() => _ExploreDetailScreenState();
}

class _ExploreDetailScreenState extends State<ExploreDetailScreen> {
  final changeExploreController = Get.put(ChangeExploreController());
  final changeHomeController = Get.put(ChangeHomeController());
  final changecpmmentsController = Get.put(FetchPostCommentsController());
  final fetchSingleStressorController =
      Get.put(FetchSingleStressorController());

  @override
  void initState() {
    super.initState();

    /// ✅ API call sirf ek dafa
    final selectedId = changeExploreController.selectedStressorId.value;
    if (selectedId.isNotEmpty) {
      fetchSingleStressorController.fetchSingleStressorDetails(selectedId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsiveHelper = ResponsiveHelper(context);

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
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: () {
                      changeHomeController.updateIndex(1);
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
      body: Obx(() {
        if (fetchSingleStressorController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = fetchSingleStressorController.postResponse.value;
        if (data == null || data.data == null || data.data!.isEmpty) {
          return const Center(child: Text("No posts found for this stressor"));
        }

        final posts = data.data!;
        final stressorName = changeExploreController.selectedTitle.value;

        return SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 16.h),

              /// Header Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: const Icon(Icons.arrow_back_ios_outlined),
                    ),
                    CustomText(
                      text: stressorName.isNotEmpty
                          ? stressorName
                          : "Explore Detail",
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff000000),
                    ),
                    Row(
                      children: [
                        Image.asset(
                          "assets/icons/tune.png",
                          width: 19.58.w,
                          height: 20.18.h,
                        ),
                        SizedBox(width: 16.h),
                        Image.asset(
                          "assets/icons/up_down.png",
                          width: 18.16.w,
                          height: 19.58.h,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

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
                    postedAt: post.createdAt ?? "",
                    avatar: post.avatar ?? "https://via.placeholder.com/40",
                  );
                },
              ),

              SizedBox(height: 100.h),
            ],
          ),
        );
      }),
    );
  }
}

class PostCard extends StatefulWidget {
  final String postId;
  final String username;
  final String title;
  final String snippet;
  final int comments;
  final String postedAt;
  final String avatar;

  const PostCard({
    super.key,
    required this.postId,
    required this.username,
    required this.title,
    required this.snippet,
    required this.comments,
    required this.postedAt,
    required this.avatar,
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
                  CustomText(
                    text: widget.title,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff000000).withValues(alpha: 0.6),
                  ),

                  SizedBox(height: 10.h),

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
                      CustomText(
                        text: widget.postedAt,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff000000).withValues(alpha: 0.6),
                      ),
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
              child: CircleAvatar(
                backgroundImage: NetworkImage(widget.avatar),
                radius: 15.r,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// class ExploreDetailScreen extends StatelessWidget {
//   ExploreDetailScreen({super.key});

//   final changeExploreController = Get.find<ChangeExploreController>();
//   final changeHomeController = Get.put(ChangeHomeController());
//   final fetchSingleStressorController = Get.put(FetchSingleStressorController());

//   @override
//   Widget build(BuildContext context) {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final selectedId = changeExploreController.selectedStressorId.value;
//       if (selectedId.isNotEmpty) {
//         fetchSingleStressorController.fetchSingleStressorDetails(selectedId);
//       }
//     });

//     return Scaffold(
//       backgroundColor: const Color(0xffF0F9FF),
//       appBar: AppBar(
//         backgroundColor: AppColors.primaryColor,
//         elevation: 0,
//         titleSpacing: 16,
//         automaticallyImplyLeading: false,
//         toolbarHeight: 100.h,
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Image.asset(
//               "assets/image/stress_rant_home.png",
//               width: 136.w,
//               height: 40.h,
//               fit: BoxFit.cover,
//             ),
//             const SizedBox(),
//           ],
//         ),
//       ),
//       body: Obx(() {
//         if (fetchSingleStressorController.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         final data = fetchSingleStressorController.postResponse.value;

//         if (data == null || data.data == null || data.data!.isEmpty) {
//           return const Center(child: Text("No posts found for this stressor"));
//         }

//         final posts = data.data!;
//         final stressorName = changeExploreController.selectedTitle.value;

//         return SingleChildScrollView(
//           child: Column(
//             children: [
//               SizedBox(height: 16.h),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     GestureDetector(
//                       onTap: () => Get.back(),
//                       child: const Icon(Icons.arrow_back_ios_outlined),
//                     ),
//                     Text(
//                       stressorName,
//                       style: TextStyle(
//                         fontSize: 20.sp,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black,
//                       ),
//                     ),
//                     const SizedBox(width: 35),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 16.h),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: posts.length,
//                 itemBuilder: (context, index) {
//                   final post = posts[index];
//                   return Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(6.r),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ListTile(
//                             leading: CircleAvatar(
//                               backgroundImage: NetworkImage(
//                                 post.avatar ?? "https://via.placeholder.com/40",
//                               ),
//                             ),
//                             title: Text(
//                               post.username ?? "Unknown",
//                               style:
//                                   const TextStyle(fontWeight: FontWeight.bold),
//                             ),
//                             trailing: Icon(Icons.share,
//                                 color: AppColors.primaryColor),
//                           ),
//                           Padding(
//                             padding:
//                                 const EdgeInsets.symmetric(horizontal: 16.0),
//                             child: Text(
//                               post.title ?? "",
//                               style: GoogleFonts.dmSans(fontSize: 15.sp),
//                             ),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 16.0, vertical: 8),
//                             child: Text(
//                               post.content ?? "",
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(color: Colors.black54),
//                             ),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.all(12.0),
//                             child: Row(
//                               children: [
//                                 const Icon(Icons.comment, size: 18),
//                                 const SizedBox(width: 6),
//                                 Text("${post.commentsCount ?? 0}"),
//                                 const Spacer(),
//                                 Text(
//                                   post.createdAt ?? "",
//                                   style: TextStyle(
//                                     fontSize: 12.sp,
//                                     color: Colors.black54,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }


// class ExploreDetailScreen extends StatelessWidget {
//   ExploreDetailScreen({super.key});

//   // final changeExploreController = Get.find<ChangeExploreController>();
//   final changeHomeController = Get.find<ChangeHomeController>();
//   final fetchPosts = Get.put(FetchPostController());
//   final changeExploreController = Get.find<ChangeExploreController>();

//   // final fetchSingleStressorController = Get.put(FetchSingleStressorController());
//   // final fetchPosts = Get.put(FetchPostController());
//   // final changeExploreScreen = Get.put(ChangeExploreController());

//   /// ✅ Dummy Posts
//   final List<Map<String, dynamic>> dummyPosts = [
//     {
//       "username": "John Doe",
//       "title": "Feeling very stressed at work today.",
//       "comments": 12,
//       "timeAgo": "2h ago",
//       "icon": "assets/image/image34.png",
//     },
//     {
//       "username": "Jane Smith",
//       "title": "Struggling with family issues.",
//       "comments": 5,
//       "timeAgo": "1d ago",
//       "icon": "assets/image/image 42.png",
//     },
//     {
//       "username": "Mike Johnson",
//       "title": "Politics are making me anxious lately.",
//       "comments": 8,
//       "timeAgo": "3d ago",
//       "icon": "assets/image/image 40.png",
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

//     return Scaffold(
//       backgroundColor: const Color(0xffF0F9FF),
//       appBar: AppBar(
//         backgroundColor: AppColors.primaryColor,
//         elevation: 0,
//         titleSpacing: 16,
//         automaticallyImplyLeading: false,
//         toolbarHeight: 100.h,
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             /// Left Logo
//             Image.asset(
//               "assets/image/stress_rant_home.png",
//               width: 136.w,
//               height: responsiveHelper.responsiveHeight(),
//               fit: BoxFit.cover,
//             ),

//             Padding(
//               padding: EdgeInsets.only(top: 30.h),
//               child: Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       changeHomeController.updateIndex(1);
//                     },
//                     child: Image.asset(
//                       "assets/image/Nyleena Bio (1) 1.png",
//                       height: 50.h,
//                       width: 50.w,
//                     ),
//                   ),
//                   SizedBox(width: 8.w),
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => Notificationpost()),
//                       );
//                     },
//                     child: Image.asset(
//                       "assets/image/bell.png",
//                       height: 35.h,
//                       width: 35.w,
//                     ),
//                   ),
//                   SizedBox(width: 8.w),
//                   GestureDetector(
//                     onTap: () {
//                       changeHomeController.updateIndex(1);
//                     },
//                     child: Image.asset(
//                       "assets/icons/search_icon.png",
//                       height: 26.h,
//                       width: 26.w,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             SizedBox(height: 16.h),

//             /// Header with Back + Title + Filters
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: const Icon(Icons.arrow_back_ios_outlined),
//                   ),
//                   Obx(() {
//                     return CustomText(
//                       text:
//                           changeExploreController.selectedTitle.value.isNotEmpty
//                               ? changeExploreController.selectedTitle.value
//                               : "Explore Detail",
//                       fontSize: 20.sp,
//                       fontWeight: FontWeight.bold,
//                       color: const Color(0xff000000),
//                     );
//                   }),
//                   Row(
//                     children: [
//                       Image.asset(
//                         "assets/icons/tune.png",
//                         width: 19.58.w,
//                         height: 20.18.h,
//                       ),
//                       SizedBox(width: 16.h),
//                       Image.asset(
//                         "assets/icons/up_down.png",
//                         width: 18.16.w,
//                         height: 19.58.h,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: 16.h),

//             Obx(() {
//               if (fetchPosts.isLoading.value) {
//                 return const PostShimmerLoader();
//               }

//               if (fetchPosts.posts.isEmpty) {
//                 return const Center(child: Text("No posts available"));
//               }

//               return ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: fetchPosts.posts.length,
//                 itemBuilder: (context, index) {
//                   final post = fetchPosts.posts[index];
//                   return singlePosts(
//                     context,
//                     "2h ago",
//                     "assets/image/image34.png",
//                     username: post.username ?? "Unknown",
//                     title: post.stressorName ?? post.title ?? "",
//                     snippet: post.content ?? "",
//                     comments: post.commentsCount,
//                     postedAt: DateTime.tryParse(post.createdAt ?? "") ??
//                         DateTime.now(),
//                     avatarPng: "assets/image/image34.png",
//                   );
//                 },
//               );
//             }),

//             // ListView.builder(
//             //   physics: const NeverScrollableScrollPhysics(),
//             //   shrinkWrap: true,
//             //   padding: EdgeInsets.zero,
//             //   itemCount: dummyPosts.length,
//             //   itemBuilder: (context, index) {
//             //     final post = dummyPosts[index];
//             //     return singlePosts(
//             //       context,
//             //       post["username"],
//             //       post["title"],
//             //       post["comments"],
//             //       post["timeAgo"],
//             //       post["icon"],
//             //     );
//             //   },
//             // ),

//             SizedBox(height: 105),
//           ],
//         ),
//       ),
//     );
//   }

//   /// Dummy Post Card
//   Widget singlePosts(BuildContext context, String datetime, String icon,
//       {required String username,
//       required String snippet,
//       required int comments,
//       required DateTime postedAt,
//       required String avatarPng,
//       required String title}) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => PostCartDetail()),
//         );
//       },
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Stack(
//           children: [
//             Container(
//               padding: EdgeInsets.only(right: 16, left: 16, bottom: 8, top: 8),
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(6.r),
//               ),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 32.0, bottom: 16),
//                     child: Column(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             CustomText(
//                               text: username,
//                               fontSize: 18.sp,
//                               fontWeight: FontWeight.w500,
//                               color: const Color(0xffABDAE2),
//                             ),
//                             const SizedBox(width: 10),
//                             Icon(
//                               size: 19,
//                               Icons.share,
//                               color: AppColors.primaryColor,
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 4.h),
//                         Align(
//                           alignment: AlignmentDirectional.centerStart,
//                           child: CustomText(
//                             text: title,
//                             fontSize: 15.sp,
//                             fontWeight: FontWeight.w400,
//                             color:
//                                 const Color(0xff000000).withValues(alpha: 0.6),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Row(
//                     children: [
//                       Row(
//                         children: [
//                           CustomText(
//                             text: "$comments",
//                             fontSize: 15.sp,
//                             fontWeight: FontWeight.w500,
//                             color: const Color(0xff000000),
//                           ),
//                           SizedBox(width: 6.w),
//                           Image.asset(
//                             "assets/icons/post_reply.png",
//                             height: 20,
//                             width: 26,
//                           ),
//                         ],
//                       ),
//                       const Spacer(),
//                       Image.asset(
//                         'assets/image/Vector (1).png',
//                         width: 12,
//                         height: 12,
//                       ),
//                       gapW8,
//                       CustomText(
//                         text: datetime,
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w400,
//                         color: const Color(0xff000000).withValues(alpha: 0.6),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             /// Icon Banner
//             Positioned(
//               top: 6,
//               left: 8,
//               child: Image.asset(
//                 icon,
//                 height: 30.h,
//                 width: 30.w,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }



// }








// class ExploreDetailScreen extends StatelessWidget {
//   ExploreDetailScreen({super.key});

//   final changeExploreController = Get.find<ChangeExploreController>();
//   final changeHomeController = Get.find<ChangeHomeController>();
//   final fetchSingleStressorController =
//       Get.put(FetchSingleStressorController());
//   final fetchPosts = Get.put(FetchPostController());
//   final changeExploreScreen = Get.put(ChangeExploreController());

//   @override
//   Widget build(BuildContext context) {
//     final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

//     return Scaffold(
//       backgroundColor: Color(0xffF0F9FF),
//       appBar: AppBar(
//         backgroundColor: AppColors.primaryColor,
//         elevation: 0,
//         titleSpacing: 16,
//         automaticallyImplyLeading: false,
//         toolbarHeight: 100.h,
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             /// Left Logo
//             Image.asset(
//               "assets/image/stress_rant_home.png",
//               width: 136.w,
//               height: responsiveHelper.responsiveHeight(),
//               fit: BoxFit.cover,
//             ),

//             Padding(
//               padding: EdgeInsets.only(top: 30.h),
//               child: Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       changeHomeController.updateIndex(1);
//                     },
//                     child: Image.asset(
//                       "assets/image/Nyleena Bio (1) 1.png",
//                       height: 50.h,
//                       width: 50.w,
//                     ),
//                   ),
//                   SizedBox(width: 8.w),
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => Notificationpost()));
//                       // changeHomeController.updateIndex(1);
//                     },
//                     child: Image.asset(
//                       "assets/image/bell.png",
//                       height: 35.h,
//                       width: 35.w,
//                     ),
//                   ),
//                   SizedBox(width: 8.w),
//                   GestureDetector(
//                     onTap: () {
//                       changeHomeController.updateIndex(1);
//                     },
//                     child: Image.asset(
//                       "assets/icons/search_icon.png",
//                       height: 26.h,
//                       width: 26.w,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: RefreshIndicator(
//         onRefresh: () async {
//           fetchPosts.fetchProfileDetails();
//         },
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               //* App Bar
//               // Container(
//               //   width: double.infinity,
//               //   decoration: BoxDecoration(color: AppColors.primaryColor),
//               //   child: Column(
//               //     children: [
//               //       SizedBox(
//               //         height: 60.h,
//               //       ),
//               //       Padding(
//               //         padding: const EdgeInsets.only(
//               //             bottom: 20.0, left: 16, right: 28),
//               //         child: Row(
//               //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               //           children: [
//               //             Image.asset(
//               //               "assets/image/stress_rant_home.png",
//               //               width: 136.w,
//               //               height: 74.h,
//               //               fit: BoxFit.cover,
//               //             ),
//               //             GestureDetector(
//               //               onTap: () {
//               //                 // changeHomeController.updateIndex(1);
//               //               },
//               //               child: Image.asset(
//               //                 "assets/icons/search_icon.png",
//               //                 height: 25.h,
//               //                 width: 25.w,
//               //               ),
//               //             )
//               //           ],
//               //         ),
//               //       ),
//               //     ],
//               //   ),
//               // ),

//               SizedBox(
//                 height: 16.h,
//               ),

//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         // Navigator.pop(context);
//                         changeExploreController.currentIndex.value = 0;
//                       },
//                       child: Icon(Icons.arrow_back_ios_outlined),
//                     ),
//                     CustomText(
//                       text: changeExploreScreen.selectedTitle.value,
//                       fontSize: 20.sp,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xff000000),
//                     ),
//                     Row(
//                       children: [
//                         Image.asset(
//                           "assets/icons/tune.png",
//                           width: 19.58.w,
//                           height: 20.18.h,
//                         ),
//                         SizedBox(
//                           width: 16.h,
//                         ),
//                         Image.asset(
//                           "assets/icons/up_down.png",
//                           width: 18.16.w,
//                           height: 19.58.h,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               SizedBox(
//                 height: 16.h,
//               ),

//               //* Post

//               Obx(() {
//                 if (fetchSingleStressorController.isLoading.value) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 final stressorData =
//                     fetchSingleStressorController.postResponse.value?.stressor;

//                 final posts = stressorData?.post ?? [];

//                 // ✅ Debug check
//                 print("🟢 Loaded Stressor ID: ${stressorData?.id}");
//                 print("🟢 Loaded Posts Count: ${posts.length}");

//                 if (posts.isEmpty) {
//                   return const Center(
//                     child: Padding(
//                       padding: EdgeInsets.only(top: 200),
//                       child: Text("No posts available"),
//                     ),
//                   );
//                 }

//                 return ListView.builder(
//                   physics: const NeverScrollableScrollPhysics(),
//                   shrinkWrap: true,
//                   itemCount: posts.length,
//                   itemBuilder: (context, index) {
//                     final post = posts[index];
//                     final createdAt = DateTime.tryParse(post.createdAt ?? '') ??
//                         DateTime.now();
//                     final Duration diff =
//                         DateTime.now().toUtc().difference(createdAt);

//                     String difference;
//                     if (diff.inSeconds < 60) {
//                       difference = '${diff.inSeconds}s ago';
//                     } else if (diff.inMinutes < 60) {
//                       difference = '${diff.inMinutes}m ago';
//                     } else if (diff.inHours < 24) {
//                       difference = '${diff.inHours}h ago';
//                     } else if (diff.inDays < 7) {
//                       difference = '${diff.inDays}d ago';
//                     } else {
//                       difference =
//                           '${createdAt.year}-${createdAt.month.toString().padLeft(2, '0')}-${createdAt.day.toString().padLeft(2, '0')}';
//                     }

//                     return singlePosts(context, post, difference);
//                   },
//                 );
//               }),

//               SizedBox(
//                 height: 105,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget singlePosts(BuildContext context, Post posts, String datetime) {
//     // ✅ Safe image loader
//     String getPostImage(String? iconStyle) {
//       if (iconStyle == null || iconStyle.isEmpty) {
//         return "https://stress-rent.vercel.app/uploads/1746176121201-image%2047.png";
//       }

//       if (!iconStyle.startsWith("http")) {
//         return "https://stress-rent.vercel.app/$iconStyle";
//       }

//       return iconStyle;
//     }

//     return GestureDetector(
//       onTap: () {
//         // Get.to(() => PostDetailScreen(post: posts));
//         Navigator.push(
//             context, MaterialPageRoute(builder: (context) => PostCartDetail()));
//       },
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Stack(
//           children: [
//             Container(
//               padding: EdgeInsets.only(right: 16, left: 16, bottom: 8, top: 8),
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(6.r),
//               ),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 32.0, bottom: 16),
//                     child: Column(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             CustomText(
//                                 text: posts.username,
//                                 // textDecoration: TextDecoration.underline,
//                                 fontSize: 18.sp,
//                                 fontWeight: FontWeight.w500,
//                                 color: Color(0xffABDAE2)),
//                             SizedBox(
//                               width: 10,
//                             ),
//                             Icon(
//                               size: 19,
//                               Icons.share,
//                               color: AppColors.primaryColor,
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: 4.h,
//                         ),
//                         //* If you need the below code just uncomment it and use it
//                         //! Do not remove the comment code
//                         // Align(
//                         //   alignment: AlignmentDirectional.centerStart,
//                         //   child: CustomText(
//                         //     text: "Did Isla really do that to Grim?",
//                         //     fontSize: 18.sp,
//                         //     fontWeight: FontWeight.w400,
//                         //     color: Color(0xff000000),
//                         //   ),
//                         // ),
//                         // SizedBox(height: 6.h,),

//                         Align(
//                           alignment: AlignmentDirectional.centerStart,
//                           child: CustomText(
//                             text: posts.title,
//                             fontSize: 15.sp,
//                             fontWeight: FontWeight.w400,
//                             color: Color(0xff000000).withValues(alpha: 0.6),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Row(
//                     children: [
//                       Row(
//                         children: [
//                           CustomText(
//                             text: "${posts.content}",
//                             fontSize: 15.sp,
//                             fontWeight: FontWeight.w500,
//                             color: Color(0xff000000),
//                           ),
//                           SizedBox(
//                             width: 6.w,
//                           ),
//                           GestureDetector(
//                             onTap: () {
//                               //changeHomeController.updateIndex(1);
//                             },
//                             child: Image.asset(
//                               "assets/icons/post_reply.png",
//                               height: 20,
//                               width: 26,
//                             ),
//                           ),
//                         ],
//                       ),
//                       Spacer(),
//                       Image.asset(
//                         'assets/image/Vector (1).png',
//                         width: 12,
//                         height: 12,
//                       ),
//                       gapW8,
//                       CustomText(
//                         text: datetime,
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w400,
//                         color: Color(0xff000000).withValues(alpha: 0.6),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             //* Banner
//             Positioned(
//               top: 6,
//               left: 8,
//               child: Image.network(
//                 getPostImage(posts.imageUrl),
//                 height: 30.h,
//                 width: 30.w,
//                 errorBuilder: (context, error, stackTrace) {
//                   return Image.asset(
//                     "assets/icons/default_icon.png",
//                     height: 34.h,
//                     width: 34.w,
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
