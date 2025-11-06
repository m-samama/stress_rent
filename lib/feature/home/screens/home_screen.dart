import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/chat/controller/chat_controller.dart';
import 'package:stress_rant/feature/home/controller/change_home_controller.dart';
import 'package:stress_rant/feature/home/controller/fetch_post_controller.dart';
import 'package:stress_rant/feature/home/controller/trending_controller.dart';
import 'package:stress_rant/feature/home/model/trending_modal.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';
import 'package:stress_rant/feature/home/screens/post_cart_detail.dart';
import 'package:stress_rant/feature/home/widgets/shimmer_loader.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
// have to tap post icon 2 times to make a post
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
                      changeHomeController.updateIndex(1);
                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (context) => SearchScreen()));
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
            HighlightCardCarousel(),

            /// Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Live Feed",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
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
                      snippet: post.title ?? "",
                      comments: post.commentsCount,
                      postedAt: post.createdAtRelative ?? "Just now",

                      // postedAt: DateTime.tryParse(post.createdAt ?? "") ??
                      //     DateTime.now(),
                      avatarPng: post.userStressLevel?.emoji?.isNotEmpty == true
                          ? post.userStressLevel!.emoji!
                          : "assets/image/default.png",
                      userId: post.userId ?? "",
                    ),
                  );
                },
              );
            }),
            gapH64,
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

  bool _isLoading = true;

  final homeController = Get.find<ChangeHomeController>();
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
                    GestureDetector(
                      onTap: () {
                        if (widget.item.userId.isNotEmpty) {
                          homeController.openUserProfile(widget.item.userId);
                        }
                      },
                      child: widget.item.avatarPng.startsWith('http')
                          ? Stack(
                              alignment: Alignment.center,
                              children: [
                                if (_isLoading)
                                  Shimmer.fromColors(
                                    baseColor: const Color(0xFFD6F0FA),
                                    highlightColor: const Color(0xFFF0F9FF),
                                    child: Container(
                                      width: 25,
                                      height: 25,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                Image.network(
                                  widget.item.avatarPng,
                                  width: 25,
                                  height: 25,
                                  fit: BoxFit.fill,
                                  loadingBuilder:
                                      (context, child, loadingProgress) {
                                    if (loadingProgress == null) {
                                      if (_isLoading) {
                                        WidgetsBinding.instance
                                            .addPostFrameCallback((_) {
                                          setState(() => _isLoading = false);
                                        });
                                      }
                                      return child;
                                    } else {
                                      return const SizedBox.shrink();
                                    }
                                  },
                                  errorBuilder: (_, __, ___) {
                                    if (_isLoading) {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) {
                                        setState(() => _isLoading = false);
                                      });
                                    }
                                    return Image.asset(
                                      "assets/image/default.png",
                                      width: 25,
                                      height: 25,
                                      fit: BoxFit.fill,
                                    );
                                  },
                                ),
                              ],
                            )
                          : Image.asset(
                              widget.item.avatarPng,
                              width: 25,
                              height: 25,
                              fit: BoxFit.fill,
                            ),
                    ),
                    // GestureDetector(
                    //   // onTap: () {
                    //   //   if (widget.item.userId.isNotEmpty) {
                    //   //     Navigator.push(
                    //   //       context,
                    //   //       MaterialPageRoute(
                    //   //         builder: (context) =>
                    //   //             UserProfileScreen(userId: widget.item.userId),
                    //   //       ),
                    //   //     );
                    //   //   }
                    //   // },
                    //   onTap: () {
                    //     if (widget.item.userId.isNotEmpty) {
                    //       homeController.openUserProfile(widget.item.userId);
                    //     }
                    //   },
                    //   child: widget.item.avatarPng.startsWith('http')
                    //       ? Image.network(
                    //           widget.item.avatarPng,
                    //           width: 25,
                    //           height: 25,
                    //           fit: BoxFit.fill,
                    //           errorBuilder: (_, __, ___) => Image.asset(
                    //             "assets/image/default.png",
                    //             width: 25,
                    //             height: 25,
                    //           ),
                    //         )
                    //       : Image.asset(
                    //           widget.item.avatarPng,
                    //           width: 25,
                    //           height: 25,
                    //           fit: BoxFit.fill,
                    //         ),
                    // ),

                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          if (widget.item.userId.isNotEmpty) {
                            homeController.openUserProfile(widget.item.userId);
                          }
                        },
                        // onTap: () {
                        //   if (widget.item.userId.isNotEmpty) {
                        //     Navigator.push(
                        //       context,
                        //       MaterialPageRoute(
                        //         builder: (context) => UserProfileScreen(
                        //             userId: widget.item.userId),
                        //       ),
                        //     );
                        //   }
                        // },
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
                  padding: const EdgeInsets.only(left: 36, right: 8, top: 6),
                  child: Text(
                    widget.item.snippet,
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                ),
                const SizedBox(height: 8),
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
                      // Text(
                      //   timeAgo(widget.item.postedAt),
                      //   style:
                      //       const TextStyle(fontSize: 12, color: Colors.grey),
                      // ),
                      Text(
                        widget.item.postedAt, // direct from backend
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
  final String postedAt;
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
    postedAt: "1h ago",
    avatarPng: "assets/image/image34.png",
    userId: "user_123",
  ),
  FeedItem(
    username: "hp990",
    title: "Family",
    snippet: "MIL overstepping is pushing my limit",
    comments: 13,
    postedAt: "2h ago",
    avatarPng: "assets/image/image23.png",
    userId: "user_123",
  ),
  FeedItem(
    username: "landyy5444",
    title: "Work",
    snippet: "Work has me no good today",
    comments: 24,
    postedAt: "2h ago",
    avatarPng: "assets/image/image24.png",
    userId: "user_123",
  ),
  FeedItem(
    username: "boatwithme3",
    title: "Thoughts",
    snippet: "I just want to say there are good days ahead",
    comments: 31,
    postedAt: "2h ago",
    avatarPng: "assets/image/image25.png",
    userId: "user_123",
  ),
  FeedItem(
    username: "clark63",
    title: "Thoughts",
    snippet: "I just want to say there are good days ahead",
    comments: 31,
    postedAt: "2h ago",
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
  final homeController = Get.find<ChangeHomeController>();
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;
  late final HighlightPostsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.put(HighlightPostsController());
    _controller.fetchHighlightPosts();

    _pageController.addListener(() {
      final page = _pageController.page?.round() ?? 0;
      if (page != _currentPage) setState(() => _currentPage = page);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_controller.isLoading.value) {
        return const HighlightCardCarouselShimmer();
      }

      final items = _controller.posts;
      if (items.isEmpty) {
        return const Center(child: Text("No highlight posts"));
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            GestureDetector(
              onTap: _previousPage,
              child: Image.asset('assets/image/Icon (1).png',
                  width: 24, height: 24),
            ),
            Expanded(
              child: SizedBox(
                height: 200,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: items.length,
                  itemBuilder: (context, index) => _buildCard(items[index]),
                ),
              ),
            ),
            GestureDetector(
              onTap: _nextPage,
              child: Image.asset('assets/image/Icon (2).png',
                  width: 24, height: 24),
            ),
          ],
        ),
      );
    });
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _nextPage() {
    if (_currentPage < (_controller.posts.length - 1)) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _buildCard(HighlightPost item) {
    final emojiOrUrl = item.user?.stressLevel?.emoji ?? "";
    final isImage = emojiOrUrl.startsWith("http");

    return GestureDetector(
      onTap: () {
        if (item.id != null && item.id!.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PostCartDetail(postId: item.id!),
            ),
          );
        }
      },
      child: Container(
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
              /// Trending Header
              Row(
                children: [
                  const Spacer(),
                  Text(
                    "Trending",
                    style: TextStyle(
                      color: AppColors.primaryColordark,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Image.asset('assets/image/Icon.png', width: 22, height: 22),
                  const Spacer(),
                  Image.asset('assets/image/Vector.png', width: 18, height: 18),
                ],
              ),
              const SizedBox(height: 10),

              /// 👤 User + Emoji Avatar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if ((item.user?.id ?? "").isNotEmpty) {
                          homeController.openUserProfile(item.user!.id!);
                        }
                      },
                      // onTap: () {
                      //   if ((item.user?.id ?? "").isNotEmpty) {
                      //     Navigator.push(
                      //       context,
                      //       MaterialPageRoute(
                      //         builder: (context) =>
                      //             UserProfileScreen(userId: item.user!.id!),
                      //       ),
                      //     );
                      //   }
                      // },
                      child: isImage
                          ? Image.network(
                              emojiOrUrl,
                              width: 30,
                              height: 30,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Text(
                                "",
                                style: TextStyle(fontSize: 30),
                              ),
                            )
                          : Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.shade100,
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                emojiOrUrl.isNotEmpty ? emojiOrUrl : "",
                                style: const TextStyle(fontSize: 30),
                              ),
                            ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        if ((item.user?.id ?? "").isNotEmpty) {
                          homeController.openUserProfile(item.user!.id!);
                        }
                      },
                      child: Text(
                        item.user?.username ?? "Unknown",
                        style: TextStyle(
                          color: AppColors.primaryColordark,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              /// Title & Content
              Center(
                child: Text(
                  item.title ?? "",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: Text(
                  item.content ?? "",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Spacer(),

              /// Footer — comments + time
              Row(
                children: [
                  Text(
                    "${item.engagementMetrics?.totalComments ?? 0}",
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(width: 5),
                  Image.asset('assets/image/Vector2.png',
                      width: 20, height: 20),
                  const Spacer(),
                  Image.asset('assets/image/Vector (1).png',
                      width: 12, height: 12),
                  const SizedBox(width: 5),
                  Text(
                    item.createdAtFormatted ?? "",
                    style: const TextStyle(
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
      ),
    );
  }
}

class HighlightCardCarouselShimmer extends StatelessWidget {
  const HighlightCardCarouselShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Image.asset('assets/image/Icon (1).png', width: 24, height: 24),
          Expanded(
            child: SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) => _buildShimmerCard(),
              ),
            ),
          ),
          Image.asset('assets/image/Icon (2).png', width: 24, height: 24),
        ],
      ),
    );
  }

  Widget _buildShimmerCard() {
    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Shimmer.fromColors(
        baseColor: const Color(0xFFD6F0FA),
        highlightColor: const Color(0xFFF0F9FF),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Spacer(),
                  Container(
                    width: 90,
                    height: 16,
                    color: Colors.white,
                  ),
                  const Spacer(),
                  Container(width: 18, height: 18, color: Colors.white),
                ],
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(width: 80, height: 14, color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Column(
                  children: [
                    Container(width: 120, height: 12, color: Colors.white),
                    const SizedBox(height: 10),
                    Container(width: 180, height: 10, color: Colors.white),
                    const SizedBox(height: 6),
                    Container(width: 150, height: 10, color: Colors.white),
                  ],
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Container(width: 20, height: 12, color: Colors.white),
                  const SizedBox(width: 5),
                  Container(width: 20, height: 20, color: Colors.white),
                  const Spacer(),
                  Container(width: 12, height: 12, color: Colors.white),
                  const SizedBox(width: 5),
                  Container(width: 60, height: 10, color: Colors.white),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
