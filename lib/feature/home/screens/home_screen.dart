import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/chat/controller/chat_controller.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
import 'package:stress_rant/feature/home/controller/fetch_post_controller.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/home/screens/post_cart_detail.dart';
import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';
import 'package:stress_rant/feature/profile/screens/user_profile.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final changeHomeController = Get.find<ChangeHomeController>();
  final fetchPosts = Get.put(FetchPostController());
  final chatMessage = Get.put(ChatController());
  String timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    if (diff.inMinutes > 0) return '${diff.inMinutes}m ago';
    return 'now';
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
            /// Left Logo
            Image.asset(
              "assets/image/stress_rant_home.png",
              width: 136.w,
              height: responsiveHelper.responsiveHeight(),
              fit: BoxFit.fill,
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
                              builder: (context) => Notificationpost()));
                      // changeHomeController.updateIndex(1);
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
                      // changeHomeController.updateIndex(1);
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
      body: RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: () async {
          await fetchPosts.fetchProfileDetails();
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          children: [
            SizedBox(height: 16.h),

            /// Highlight Carousel
            const HighlightCardCarousel(),

            /// Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Live Feed",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Image.asset(
                        'assets/image/Vector (3).png',
                        width: 20,
                        height: 20,
                      ),
                      gapW12,
                      Image.asset(
                        'assets/image/Vector (2).png',
                        width: 20,
                        height: 20,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Obx(() {
              if (fetchPosts.isLoading.value) {
                return const PostShimmerLoader();
              }

              if (fetchPosts.posts.isEmpty) {
                return const Center(child: Text("No posts available"));
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: fetchPosts.posts.length,
                itemBuilder: (context, index) {
                  final post = fetchPosts.posts[index];
                  return FeedTile(
                    postId: post.id ?? "",
                    item: FeedItem(
                      username: post.username ?? "Unknown",
                      title: post.stressorName ?? post.title ?? "",
                      snippet: post.content ?? "",
                      comments: post.commentsCount,
                      postedAt: DateTime.tryParse(post.createdAt ?? "") ??
                          DateTime.now(),
                      avatarPng: post.userStressLevel?.emoji?.isNotEmpty == true
                          ? post.userStressLevel!
                              .emoji! // ✅ use emoji URL instead of avatar
                          : "assets/image/default.png",

                      // avatarPng: "assets/image/image34.png", // fallback
                      userId: post.userId ?? "",
                    ),
                  );
                },
              );
            }),

            gapH64,
          ],
        ),
      ),
    );
  }
}

/// ---------- FEED TILE ----------
class FeedTile extends StatefulWidget {
  final String postId;
  final FeedItem item;
  const FeedTile({super.key, required this.postId, required this.item});

  @override
  State<FeedTile> createState() => _FeedTileState();
}

class _FeedTileState extends State<FeedTile> {
  final FetchPostController postController = Get.find<FetchPostController>();

  String timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inDays > 0) return "${diff.inDays}d";
    if (diff.inHours > 0) return "${diff.inHours}h";
    if (diff.inMinutes > 0) return "${diff.inMinutes}m";
    return "now";
  }

  /// REPORT
  Future<void> handleReport() async {
    await postController.reportUser(
      reportedUserId: widget.item.userId,
      reportType: "HARASSMENT", // default
      description: "Inappropriate content reported",
    );

    // Agar successfully report ho gaya to us post ko remove kar do
    postController.posts.removeWhere((p) => p.id == widget.postId);
  }

  /// BLOCK
  Future<void> handleBlock() async {
    await postController.blockUser(
      blockedUserId: widget.item.userId,
      reason: "HARASSMENT", // or "SPAM"
      notes: "User was sending spam messages",
    );

    // Agar successfully block ho gaya to post ko hata do
    postController.posts.removeWhere((p) => p.id == widget.postId);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PostCartDetail(postId: widget.postId),
            ),
          );
        },
        child: Card(
          color: Colors.white,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: Color(0xffE0F0F5)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: widget.item.avatarPng.startsWith('http')
                          ? Image.network(
                              widget.item.avatarPng,
                              width: 28,
                              height: 28,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Image.asset(
                                "assets/image/default.png",
                                width: 28,
                                height: 28,
                              ),
                            )
                          : Image.asset(
                              widget.item.avatarPng,
                              width: 28,
                              height: 28,
                              fit: BoxFit.cover,
                            ),
                    ),

                    // GestureDetector(
                    //   onTap: () {
                    //     if (widget.item.userId.isNotEmpty) {
                    //       Navigator.push(
                    //         context,
                    //         MaterialPageRoute(
                    //           builder: (context) =>
                    //               UserProfileScreen(userId: widget.item.userId),
                    //         ),
                    //       );
                    //     }
                    //   },
                    //   child: Image.asset(
                    //     widget.item.avatarPng,
                    //     width: 28,
                    //     height: 28,
                    //   ),
                    // ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          if (widget.item.userId.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UserProfileScreen(
                                    userId: widget.item.userId),
                              ),
                            );
                          }
                        },
                        child: Text(
                          widget.item.username,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryColordark,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      widget.item.title,
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black),
                    ),
                    const Spacer(),
                    Image.asset(
                      'assets/image/Vector.png',
                      width: 18,
                      height: 18,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 36, right: 8, top: 2),
                  child: Text(
                    widget.item.snippet,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(left: 12, right: 8),
                  child: Row(
                    children: [
                      Text("${widget.item.comments}",
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black)),
                      const SizedBox(width: 4),
                      Image.asset(
                        'assets/image/Vector2.png',
                        width: 18,
                        height: 18,
                      ),
                      const Spacer(),

                      /// ======= Popup Menu =======
                      PopupMenuButton<String>(
                        color: Colors.white,
                        offset: const Offset(-20, 0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        elevation: 3,
                        padding: EdgeInsets.zero,
                        onSelected: (value) async {
                          if (value == "Report") {
                            await handleReport();
                          } else if (value == "Block") {
                            await handleBlock();
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem<String>(
                            value: "Report",
                            height: 34,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                "Report",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                          const PopupMenuItem<String>(
                            value: "Block",
                            height: 34,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                "Block",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ],
                        child: Image.asset(
                          'assets/image/Vector (1).png',
                          width: 15,
                          height: 15,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        timeAgo(widget.item.postedAt),
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------- MOCK DATA ----------
class FeedItem {
  final String username;
  final String title;
  final String snippet;
  final int comments;
  final DateTime postedAt;
  final String avatarPng;
  final String userId;

  FeedItem({
    required this.username,
    required this.title,
    required this.snippet,
    required this.comments,
    required this.postedAt,
    required this.avatarPng,
    required this.userId,
  });
}

/// Some demo posts
final List<FeedItem> mockFeed = [
  FeedItem(
    username: "s644m",
    title: "Postpartum",
    snippet: "Is there really another side to this?",
    comments: 22,
    postedAt: DateTime.now().subtract(const Duration(hours: 1)),
    avatarPng: "assets/image/image34.png",
    userId: "user_123",
  ),
  FeedItem(
    username: "hp990",
    title: "Family",
    snippet: "MIL overstepping is pushing my limit",
    comments: 13,
    postedAt: DateTime.now().subtract(const Duration(hours: 2)),
    avatarPng: "assets/image/image23.png",
    userId: "user_123",
  ),
  FeedItem(
    username: "landyy5444",
    title: "Work",
    snippet: "Work has me no good today",
    comments: 24,
    postedAt: DateTime.now().subtract(const Duration(hours: 2)),
    avatarPng: "assets/image/image24.png",
    userId: "user_123",
  ),
  FeedItem(
    username: "boatwithme3",
    title: "Thoughts",
    snippet: "I just want to say there are good days ahead",
    comments: 31,
    postedAt: DateTime.now().subtract(const Duration(hours: 2)),
    avatarPng: "assets/image/image25.png",
    userId: "user_123",
  ),
  FeedItem(
    username: "clark63",
    title: "Thoughts",
    snippet: "I just want to say there are good days ahead",
    comments: 31,
    postedAt: DateTime.now().subtract(const Duration(hours: 2)),
    avatarPng: "assets/image/image26.png",
    userId: "user_123",
  ),
];

/// ---------- HIGHLIGHT CARD CAROUSEL ----------

class HighlightCardCarousel extends StatefulWidget {
  const HighlightCardCarousel({super.key});

  @override
  State<HighlightCardCarousel> createState() => _HighlightCardCarouselState();
}

class _HighlightCardCarouselState extends State<HighlightCardCarousel> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;

  final List<Map<String, String>> items = [
    {
      "username": "s644m",
      "content":
          "My job laid me of due to RTO after\n5 years of top sales on my part. I\nfeels so wrong, and I am reeling...",
    },
    {
      "username": "alex",
      "content": "Just got promoted! Feeling blessed and grateful",
    },
    {
      "username": "neena",
      "content": "Taking a solo trip to the mountains",
    },
  ];

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _nextPage() {
    if (_currentPage < items.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          // Left Arrow
          GestureDetector(
            onTap: _previousPage,
            child: Image.asset(
              'assets/image/Icon (1).png',
              width: 24,
              height: 24,
            ),
          ),

          // Main Carousel
          Expanded(
            child: SizedBox(
              height: 200, // Card height
              child: PageView.builder(
                controller: _pageController,
                itemCount: items.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _buildCard(item["username"]!, item["content"]!);
                },
              ),
            ),
          ),

          // Right Arrow
          GestureDetector(
            onTap: _nextPage,
            child: Image.asset(
              'assets/image/Icon (2).png',
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String username, String content) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8.0,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Spacer(),
                Text(
                  "Trending",
                  style: TextStyle(
                      color: AppColors.primaryColordark,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 8),
                Image.asset(
                  'assets/image/Icon.png',
                  width: 22,
                  height: 22,
                ),
                const Spacer(),
                Image.asset(
                  'assets/image/Vector.png',
                  width: 18,
                  height: 18,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Image.asset(
                    "assets/image/s1.png",
                    width: 50,
                    fit: BoxFit.cover,
                  ),
                  Text(
                    username,
                    style: TextStyle(
                      color: AppColors.primaryColordark,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Center(
              child: Text(
                content,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
            ),
            const Spacer(),
            Row(
              children: [
                const Text("70", style: TextStyle(fontSize: 14)),
                const SizedBox(width: 5),
                Image.asset(
                  'assets/image/Vector2.png',
                  width: 20,
                  height: 20,
                ),
                const Spacer(),
                Image.asset(
                  'assets/image/Vector (1).png',
                  width: 12,
                  height: 12,
                ),
                const SizedBox(width: 5.0),
                const Text(
                  '3h',
                  style: TextStyle(
                    color: Color(0xFF666666),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// flutter build apk --release

// class HomeScreen extends StatelessWidget {
//   HomeScreen({super.key});

//   final changeHomeController = Get.find<ChangeHomeController>();
//   final fetchPosts = Get.put(FetchPostController());
//   final chatMessage = Get.put(ChatController());

//   @override
//   Widget build(BuildContext context) {
//     final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

//     return Scaffold(
//       backgroundColor: const Color(0xffF0F9FF),
//       body: RefreshIndicator(
//         color: AppColors.primaryColor,
//         onRefresh: () async {
//           await fetchPosts.fetchProfileDetails();
//         },
//         child: ListView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           padding: EdgeInsets.zero,
//           children: [
//             //* App Bar
//             Container(
//               width: double.infinity,
//               decoration: BoxDecoration(color: AppColors.primaryColor),
//               child: Column(
//                 children: [
//                   SizedBox(height: 60.h),
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 20.0, left: 16, right: 28),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Image.asset(
//                           "assets/image/stress_rant_home.png",
//                           width: 136.w,
//                           height: responsiveHelper.responsiveHeight(),
//                           fit: BoxFit.cover,
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             changeHomeController.updateIndex(1);
//                           },
//                           child: Image.asset(
//                             "assets/icons/search_icon.png",
//                             height: 25.h,
//                             width: 25.w,
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: 16.h),

//             //* Header
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const SizedBox(width: 28),
//                   CustomText(
//                     text: "Community Feed",
//                     fontSize: 20.sp,
//                     fontWeight: FontWeight.w400,
//                     color: const Color(0xff000000),
//                   ),
//                   Row(
//                     children: [
//                       Image.asset("assets/icons/tune.png", width: 20.w, height: 20.h),
//                       SizedBox(width: 16.w),
//                       Image.asset("assets/icons/up_down.png", width: 18.w, height: 19.h),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: 16.h),

//             //* Posts Section
//             Obx(() {
//               final posts = fetchPosts.postResponse.value?.post;

//               if (posts == null) {
//                 return const PostShimmerLoader();
//               }

//               if (posts.isEmpty) {
//                 return const Center(
//                   child: Padding(
//                     padding: EdgeInsets.only(top: 100),
//                     child: Text("No posts available"),
//                   ),
//                 );
//               }

//               return ListView.builder(
//                 physics: const NeverScrollableScrollPhysics(), // Nested scroll
//                 shrinkWrap: true,
//                 padding: EdgeInsets.zero,
//                 itemCount: posts.length,
//                 itemBuilder: (context, index) {

//                   final createdAt = DateTime.parse(posts[index].createdAt!).toUtc();
//                   final Duration diff = DateTime.now().toUtc().difference(createdAt);

//                   String difference;

//                   if (diff.inSeconds < 60) {
//                     difference = '${diff.inSeconds}s ago';
//                   } else if (diff.inMinutes < 60) {
//                     difference = '${diff.inMinutes}m ago';
//                   } else if (diff.inHours < 24) {
//                     difference = '${diff.inHours}h ago';
//                   } else if (diff.inDays < 360) {
//                     difference = '${diff.inDays}d ago';
//                   } else {
//                     difference = '${createdAt.year}-${createdAt.month.toString().padLeft(2, '0')}-${createdAt.day.toString().padLeft(2, '0')}';
//                   }

//                   return PostCard(post: posts[index], dateTime: difference,);
//                 },
//               );
//             }),

//             const SizedBox(height: 105),
//           ],
//         ),
//       ),
//     );
//   }
// }



