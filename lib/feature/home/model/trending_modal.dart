class HighlightPostsResponse {
  final int status;
  final String message;
  final List<HighlightPost> data;

  HighlightPostsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory HighlightPostsResponse.fromJson(Map<String, dynamic> json) {
    return HighlightPostsResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => HighlightPost.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class HighlightPost {
  final String? id;
  final String? title;
  final String? content;
  final String? type;
  final String? imageUrl;
  final String? createdAt;
  final String? createdAtFormatted;
  final EngagementMetrics? engagementMetrics;
  final PostUser? user;
  final Stressor? stressor;
  final bool? isLiked;

  HighlightPost({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.imageUrl,
    required this.createdAt,
    required this.createdAtFormatted,
    required this.engagementMetrics,
    required this.user,
    required this.stressor,
    required this.isLiked,
  });

  factory HighlightPost.fromJson(Map<String, dynamic> json) {
    return HighlightPost(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      type: json['type'] ?? '',
      imageUrl: json['image_url'] ?? '',
      createdAt: json['created_at'] ?? '',
      createdAtFormatted: json['created_at_formatted'] ?? '',
      engagementMetrics:
          EngagementMetrics.fromJson(json['engagement_metrics'] ?? {}),
      user: PostUser.fromJson(json['user'] ?? {}),
      stressor: Stressor.fromJson(json['stressor'] ?? {}),
      isLiked: json['is_liked'] ?? false,
    );
  }
}

class EngagementMetrics {
  final int? totalLikes;
  final int? totalComments;
  final int? recentComments;

  EngagementMetrics({
    required this.totalLikes,
    required this.totalComments,
    required this.recentComments,
  });

  factory EngagementMetrics.fromJson(Map<String, dynamic> json) {
    return EngagementMetrics(
      totalLikes: json['total_likes'] ?? 0,
      totalComments: json['total_comments'] ?? 0,
      recentComments: json['recent_comments'] ?? 0,
    );
  }
}

class PostUser {
  final String? id;
  final String? username;
  final String? avatar;
  final StressLevel? stressLevel;

  PostUser({
    required this.id,
    required this.username,
    required this.avatar,
    required this.stressLevel,
  });

  factory PostUser.fromJson(Map<String, dynamic> json) {
    return PostUser(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      avatar: json['avatar'] ?? '',
      stressLevel: StressLevel.fromJson(json['stress_level'] ?? {}),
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
    required this.levelNumber,
    required this.emoji,
    required this.description,
    required this.color,
    required this.theme,
  });

  factory StressLevel.fromJson(Map<String, dynamic> json) {
    return StressLevel(
      levelNumber: json['level_number'] ?? 0,
      emoji: json['emoji'] ?? '',
      description: json['description'] ?? '',
      color: json['color'] ?? '',
      theme: json['theme'] ?? '',
    );
  }
}

class Stressor {
  final String? name;
  final String? icon;
  final String? color;

  Stressor({
    required this.name,
    required this.icon,
    required this.color,
  });

  factory Stressor.fromJson(Map<String, dynamic> json) {
    return Stressor(
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
      color: json['color'] ?? '',
    );
  }
}
