import 'dart:convert';

StressorsResponse stressorsResponseFromJson(String str) =>
    StressorsResponse.fromJson(json.decode(str));

String stressorsResponseToJson(StressorsResponse data) =>
    json.encode(data.toJson());

class StressorsResponse {
  final int status;
  final String message;
  final StressorsData data;

  StressorsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory StressorsResponse.fromJson(Map<String, dynamic> json) =>
      StressorsResponse(
        status: json["status"],
        message: json["message"],
        data: StressorsData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data.toJson(),
      };
}

class StressorsData {
  final List<StressorResultexplore> results;
  final StressorsMetadata metadata;

  StressorsData({
    required this.results,
    required this.metadata,
  });

  factory StressorsData.fromJson(Map<String, dynamic> json) => StressorsData(
        results: List<StressorResultexplore>.from(
            json["results"].map((x) => StressorResultexplore.fromJson(x))),
        metadata: StressorsMetadata.fromJson(json["metadata"]),
      );

  Map<String, dynamic> toJson() => {
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
        "metadata": metadata.toJson(),
      };
}

class StressorResultexplore {
  final String itemType;
  final String itemId;
  final int relevanceScore;
  final StressorData data;

  StressorResultexplore({
    required this.itemType,
    required this.itemId,
    required this.relevanceScore,
    required this.data,
  });

  factory StressorResultexplore.fromJson(Map<String, dynamic> json) => StressorResultexplore(
        itemType: json["item_type"],
        itemId: json["item_id"],
        relevanceScore: json["relevance_score"],
        data: StressorData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "item_type": itemType,
        "item_id": itemId,
        "relevance_score": relevanceScore,
        "data": data.toJson(),
      };
}

class StressorData {
  final String id;
  final String name;
  final String icon;
  final String color;
  final EngagementMetrics engagementMetrics;
  final List<RecentPostPreview> recentPostsPreview;

  StressorData({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.engagementMetrics,
    required this.recentPostsPreview,
  });

  factory StressorData.fromJson(Map<String, dynamic> json) => StressorData(
        id: json["id"],
        name: json["name"],
        icon: json["icon"],
        color: json["color"],
        engagementMetrics:
            EngagementMetrics.fromJson(json["engagement_metrics"]),
        recentPostsPreview: List<RecentPostPreview>.from(
            json["recent_posts_preview"]
                .map((x) => RecentPostPreview.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "icon": icon,
        "color": color,
        "engagement_metrics": engagementMetrics.toJson(),
        "recent_posts_preview":
            List<dynamic>.from(recentPostsPreview.map((x) => x.toJson())),
      };
}

class EngagementMetrics {
  final int postsCount;
  final int usersInterestedCount;

  EngagementMetrics({
    required this.postsCount,
    required this.usersInterestedCount,
  });

  factory EngagementMetrics.fromJson(Map<String, dynamic> json) =>
      EngagementMetrics(
        postsCount: json["posts_count"],
        usersInterestedCount: json["users_interested_count"],
      );

  Map<String, dynamic> toJson() => {
        "posts_count": postsCount,
        "users_interested_count": usersInterestedCount,
      };
}

class RecentPostPreview {
  final String id;
  final String title;
  final String content;
  final String createdAt;
  final String username;
  final String avatar;
  final int likesCount;
  final int commentsCount;
  final String createdAtFormatted;
  final String contentPreview;

  RecentPostPreview({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.username,
    required this.avatar,
    required this.likesCount,
    required this.commentsCount,
    required this.createdAtFormatted,
    required this.contentPreview,
  });

  factory RecentPostPreview.fromJson(Map<String, dynamic> json) =>
      RecentPostPreview(
        id: json["id"],
        title: json["title"],
        content: json["content"],
        createdAt: json["created_at"],
        username: json["username"],
        avatar: json["avatar"],
        likesCount: json["likes_count"],
        commentsCount: json["comments_count"],
        createdAtFormatted: json["created_at_formatted"],
        contentPreview: json["content_preview"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "content": content,
        "created_at": createdAt,
        "username": username,
        "avatar": avatar,
        "likes_count": likesCount,
        "comments_count": commentsCount,
        "created_at_formatted": createdAtFormatted,
        "content_preview": contentPreview,
      };
}

class StressorsMetadata {
  final String query;
  final int totalResults;

  StressorsMetadata({
    required this.query,
    required this.totalResults,
  });

  factory StressorsMetadata.fromJson(Map<String, dynamic> json) =>
      StressorsMetadata(
        query: json["query"],
        totalResults: json["total_results"],
      );

  Map<String, dynamic> toJson() => {
        "query": query,
        "total_results": totalResults,
      };
}
