class UsersProfileResponse {
  final int? status;
  final String? message;
  final UsersProfile? data;

  UsersProfileResponse({
    this.status,
    this.message,
    this.data,
  });

  factory UsersProfileResponse.fromJson(Map<String, dynamic> json) {
    return UsersProfileResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? UsersProfile.fromJson(json['data']) : null,
    );
  }
}

class UsersProfile {
  final String? id;
  final String? username;
  final String? email;
  final String? avatar;
  final String? cover;
  final String? bio;
  final UserPost? latestPost;
  // final String? latestPost;
  final String? location;
  final String? phoneNo;
  final String? dob;
  final String? createdAt;
  final String? iconTheme;
  final Stats? stats;
  final List<UserFollower>? followersList;
  final List<UserFollower>? followingList;
  final List<UserPost>? posts;
  final StressLevel? stressLevel;

  /// 🟩 Added stress_level
  // final StressLevel? stressLevel;

  /// 🟩 Added new fields from JSON
  final List<StressorItem>? stressors;
  final List<StressorItem>? joyItems;

  UsersProfile({
    this.id,
    this.username,
    this.email,
    this.avatar,
    this.cover,
    this.bio,
    this.latestPost,
    this.location,
    this.phoneNo,
    this.dob,
    this.createdAt,
    this.stats,
    this.followersList,
    this.followingList,
    this.posts,
    this.stressLevel,
    this.iconTheme,

    /// 🟩 Constructor me naya add
    this.stressors,
    this.joyItems,
  });
  UsersProfile copyWith({
    String? avatar,
    String? username,
    String? bio,
    String? cover,
    // String? latestPost,
    UserPost? latestPost,
  }) {
    return UsersProfile(
      id: id,
      username: username ?? this.username,
      bio: bio ?? this.bio,
      avatar: avatar ?? this.avatar,
      cover: cover ?? this.cover,
      // latestPost: latestPost ?? this.latestPost,
      latestPost: latestPost ?? this.latestPost,
      stats: stats,
      stressLevel: stressLevel,
    );
  }

  factory UsersProfile.fromJson(Map<String, dynamic> json) {
    return UsersProfile(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      avatar: json['avatar'],
      cover: json['cover_image'],
      bio: json['bio'],
      // latestPost: json['latest_post'],
      location: json['location'],
      phoneNo: json['phoneNo'],
      dob: json['dob'],
      createdAt: json['created_at'],

      /// 🔹 Latest post object
      latestPost: json['latest_post'] != null
          ? UserPost.fromJson(json['latest_post'])
          : null,

      /// 🔹 Stress level
      stressLevel: json['stress_level'] != null
          ? StressLevel.fromJson(json['stress_level'])
          : null,

      /// 🔹 Stats
      stats: json['stats'] != null ? Stats.fromJson(json['stats']) : null,

      /// 🔹 Followers & Following list
      followersList: (json['followers_list'] as List?)
              ?.map((e) => UserFollower.fromJson(e))
              .toList() ??
          [],
      // stats: json['stats'] != null ? Stats.fromJson(json['stats']) : null,
      // followersList: (json['followers_list'] as List?)
      //         ?.map((e) => UserFollower.fromJson(e))
      //         .toList() ??
      //     [],
      followingList: (json['following_list'] as List?)
              ?.map((e) => UserFollower.fromJson(e))
              .toList() ??
          [],
      posts:
          (json['posts'] as List?)?.map((e) => UserPost.fromJson(e)).toList() ??
              [],

      ///  stress_level parsing
      // stressLevel: json['stress_level'] != null
      //     ? StressLevel.fromJson(json['stress_level'])
      //     : null,

      /// New: stressors list parsing
      stressors: (json['stressors'] as List?)
              ?.map((e) => StressorItem.fromJson(e))
              .toList() ??
          [],

      ///  New: joy_items list parsing
      joyItems: (json['joy_items'] as List?)
              ?.map((e) => StressorItem.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class StressLevel {
  final int? levelNumber;
  final String? emoji;
  final String? description;
  final String? color;
  final String? theme;

  StressLevel({
    this.levelNumber,
    this.emoji,
    this.description,
    this.color,
    this.theme,
  });

  factory StressLevel.fromJson(Map<String, dynamic> json) {
    return StressLevel(
      levelNumber: json['level_number'],
      emoji: json['emoji'],
      description: json['description'],
      color: json['color'],
      theme: json['theme'],
    );
  }
}

class Stats {
  final int? followers;
  final int? following;
  final int? posts;

  Stats({this.followers, this.following, this.posts});

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      followers: json['followers'],
      following: json['following'],
      posts: json['posts'],
    );
  }
}

class UserFollower {
  final String? id;
  final String? username;
  final String? avatar;

  final String? bio;
  final String? location;
  final String? followedAt;
  final int? postCount;
  final int? mutualFollowers;
  final bool? isFollowingBack;
  final String? latestPost;

  UserFollower({
    this.id,
    this.username,
    this.avatar,
    this.bio,
    this.location,
    this.followedAt,
    this.postCount,
    this.mutualFollowers,
    this.isFollowingBack,
    this.latestPost,
  });

  factory UserFollower.fromJson(Map<String, dynamic> json) {
    return UserFollower(
      id: json['id'],
      username: json['username'],
      avatar: json['avatar'],
      bio: json['bio'],
      location: json['location'],
      followedAt: json['followed_at'],
      postCount: json['post_count'],
      mutualFollowers: json['mutual_followers'],
      isFollowingBack: json['is_following_back'],
      latestPost: json['latest_post'],
    );
  }
}

class UserPost {
  final String? id;
  final String? title;
  final String? content;
  final String? type;
  final String? imageUrl;
  final String? createdAt;
  final String? stressorName;
  final String? stressorIcon;
  final String? stressorColor;
  final int? likesCount;
  final int? commentsCount;
  final String? createdAtFormatted;
  final List<dynamic>? recentComments;
  final bool? isLiked;
  final StressLevel? userStressLevel;

  UserPost({
    this.id,
    this.title,
    this.content,
    this.type,
    this.imageUrl,
    this.createdAt,
    this.stressorName,
    this.stressorIcon,
    this.stressorColor,
    this.likesCount,
    this.commentsCount,
    this.createdAtFormatted,
    this.recentComments,
    this.isLiked,
    this.userStressLevel,
  });

  factory UserPost.fromJson(Map<String, dynamic> json) {
    return UserPost(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      type: json['type'],
      imageUrl: json['image_url'],
      createdAt: json['created_at'],
      stressorName: json['stressor_name'],
      stressorIcon: json['stressor_icon'],
      stressorColor: json['stressor_color'],
      likesCount: json['likes_count'],
      commentsCount: json['comments_count'],
      createdAtFormatted: json['created_at_formatted'],
      recentComments: json['recent_comments'] ?? [],
      isLiked: json['is_liked'],
      userStressLevel: json['user_stress_level'] != null
          ? StressLevel.fromJson(json['user_stress_level'])
          : null,
    );
  }
}

/// 🟩 New class for Stressor and Joy items
class StressorItem {
  final int? id;
  final String? name;
  final String? type;
  final String? icon;
  final String? color;

  StressorItem({
    this.id,
    this.name,
    this.type,
    this.icon,
    this.color,
  });

  factory StressorItem.fromJson(Map<String, dynamic> json) {
    return StressorItem(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      icon: json['icon'],
      color: json['color'],
    );
  }
}

class FollowResponse1 {
  final int status;
  final String message;
  final FollowData? data;

  FollowResponse1({
    required this.status,
    required this.message,
    this.data,
  });

  factory FollowResponse1.fromJson(Map<String, dynamic> json) {
    return FollowResponse1(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null ? FollowData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class FollowData {
  final String followId;

  FollowData({required this.followId});

  factory FollowData.fromJson(Map<String, dynamic> json) {
    return FollowData(followId: json['followId'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'followId': followId};
  }
}
