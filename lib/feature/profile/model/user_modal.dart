class UsersProfileResponse2 {
  final int status;
  final String message;
  final UsersProfile2 data;

  UsersProfileResponse2({
    required this.status,
    required this.message,
    required this.data,
  });

  factory UsersProfileResponse2.fromJson(Map<String, dynamic> json) {
    return UsersProfileResponse2(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: UsersProfile2.fromJson(json['data'] ?? {}),
    );
  }
}

class UsersProfile2 {
  final String? id;
  final String? username;
  final String? email;
  final String? avatar;
  final String? cover;
  final String? bio;
  final String? location;
  final String? phoneNo;
  final String? dob;
  final String? createdAt;
  final String? iconTheme; // 🆕 added
  final StressLevel2? stressLevel; // 🆕 added
  final UserPost2? latestPost; // 🆕 added
  final UserStats2? stats;
  final bool? isFollowing;
  final List<UserPost2> posts;

  UsersProfile2({
    required this.id,
    required this.username,
    required this.email,
    required this.avatar,
    required this.cover,
    required this.bio,
    required this.location,
    required this.phoneNo,
    required this.dob,
    required this.createdAt,
    required this.iconTheme,
    required this.stressLevel,
    required this.latestPost,
    required this.stats,
    required this.isFollowing,
    required this.posts,
  });

  factory UsersProfile2.fromJson(Map<String, dynamic> json) {
    return UsersProfile2(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      avatar: json['avatar'] ?? '',
      cover: json['cover_image'] ?? '',
      bio: json['bio'] ?? '',
      location: json['location'] ?? '',
      phoneNo: json['phoneNo'] ?? '',
      dob: json['dob'] ?? '',
      createdAt: json['created_at'] ?? '',
      iconTheme: json['icon_theme'] ?? '', // 🆕 added
      stressLevel: json['stress_level'] != null
          ? StressLevel2.fromJson(json['stress_level'])
          : null, // 🆕 added
      latestPost: json['latest_post'] != null
          ? UserPost2.fromJson(json['latest_post'])
          : null, // 🆕 added
      stats: UserStats2.fromJson(json['stats'] ?? {}),
      isFollowing: json['is_following'] ?? false,
      posts: (json['posts'] as List? ?? [])
          .map((post) => UserPost2.fromJson(post))
          .toList(),
    );
  }
}

class UserStats2 {
  final int followers;
  final int following;
  final int posts;

  UserStats2({
    required this.followers,
    required this.following,
    required this.posts,
  });

  factory UserStats2.fromJson(Map<String, dynamic> json) {
    return UserStats2(
      followers: json['followers'] ?? 0,
      following: json['following'] ?? 0,
      posts: json['posts'] ?? 0,
    );
  }
}

class UserPost2 {
  final String id;
  final String title;
  final String content;
  final String type;
  final String? imageUrl;
  final String createdAt;
  final String stressorName;
  final String stressorIcon;
  final String stressorColor;
  final String? iconTheme; // 🆕 added
  final int likesCount;
  final int commentsCount;
  final String createdAtFormatted;
  final bool isLiked;
  final StressLevel2? userStressLevel; // 🆕 added

  UserPost2({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    this.imageUrl,
    required this.createdAt,
    required this.stressorName,
    required this.stressorIcon,
    required this.stressorColor,
    required this.iconTheme,
    required this.likesCount,
    required this.commentsCount,
    required this.createdAtFormatted,
    required this.isLiked,
    required this.userStressLevel,
  });

  factory UserPost2.fromJson(Map<String, dynamic> json) {
    return UserPost2(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      type: json['type'] ?? '',
      imageUrl: json['image_url'],
      createdAt: json['created_at'] ?? '',
      stressorName: json['stressor_name'] ?? '',
      stressorIcon: json['stressor_icon'] ?? '',
      stressorColor: json['stressor_color'] ?? '',
      iconTheme: json['icon_theme'] ?? '', // 🆕 added
      likesCount: json['likes_count'] ?? 0,
      commentsCount: json['comments_count'] ?? 0,
      createdAtFormatted: json['created_at_formatted'] ?? '',
      isLiked: json['is_liked'] ?? false,
      userStressLevel: json['user_stress_level'] != null
          ? StressLevel2.fromJson(json['user_stress_level'])
          : null, // 🆕 added
    );
  }
}

class StressLevel2 {
  final int? levelNumber;
  final String? emoji;
  final String? description;
  final String? color;
  final String? theme;

  StressLevel2({
    required this.levelNumber,
    required this.emoji,
    required this.description,
    required this.color,
    required this.theme,
  });

  factory StressLevel2.fromJson(Map<String, dynamic> json) {
    return StressLevel2(
      levelNumber: json['level_number'] ?? 0,
      emoji: json['emoji'] ?? '',
      description: json['description'] ?? '',
      color: json['color'] ?? '',
      theme: json['theme'] ?? '',
    );
  }
}
