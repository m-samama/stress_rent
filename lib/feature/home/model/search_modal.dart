import 'dart:convert';

/// ✅ Parse JSON from API
SearchResponse searchResponseFromJson(String str) =>
    SearchResponse.fromJson(json.decode(str));

/// ✅ Convert Model back to JSON String
String searchResponseToJson(SearchResponse data) => json.encode(data.toJson());

/// 🔹 Main Response Class
class SearchResponse {
  final int status;
  final String message;
  final SearchData? data;

  SearchResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) => SearchResponse(
        status: json["status"] ?? 0,
        message: json["message"] ?? '',
        data: json["data"] == null ? null : SearchData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

/// 🔹 Data Object (contains results + metadata)
class SearchData {
  final List<SearchResult> results;
  final Metadata? metadata;

  SearchData({
    required this.results,
    this.metadata,
  });

  factory SearchData.fromJson(Map<String, dynamic> json) => SearchData(
        results: json["results"] == null
            ? []
            : List<SearchResult>.from(
                json["results"].map((x) => SearchResult.fromJson(x))),
        metadata: json["metadata"] == null
            ? null
            : Metadata.fromJson(json["metadata"]),
      );

  Map<String, dynamic> toJson() => {
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
        "metadata": metadata?.toJson(),
      };
}

/// 🔹 Each Search Result (post, user, etc.)
class SearchResult {
  final String itemType;
  final String itemId;
  final double relevanceScore;
  final PostData data;

  SearchResult({
    required this.itemType,
    required this.itemId,
    required this.relevanceScore,
    required this.data,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) => SearchResult(
        itemType: json["item_type"] ?? '',
        itemId: json["item_id"] ?? '',
        relevanceScore: (json["relevance_score"] ?? 0).toDouble(),
        data: PostData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "item_type": itemType,
        "item_id": itemId,
        "relevance_score": relevanceScore,
        "data": data.toJson(),
      };
}

/// 🔹 Post Data (Nested)
class PostData {
  final String id;
  final String title;
  final String content;
  final String type;
  final String? imageUrl;
  final String createdAt;
  final String createdAtFormatted;
  final User user;
  final Stressor stressor;
  final Engagement engagement;

  PostData({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    this.imageUrl,
    required this.createdAt,
    required this.createdAtFormatted,
    required this.user,
    required this.stressor,
    required this.engagement,
  });

  factory PostData.fromJson(Map<String, dynamic> json) => PostData(
        id: json["id"] ?? '',
        title: json["title"] ?? '',
        content: json["content"] ?? '',
        type: json["type"] ?? '',
        imageUrl: json["image_url"],
        createdAt: json["created_at"] ?? '',
        createdAtFormatted: json["created_at_formatted"] ?? '',
        user: User.fromJson(json["user"]),
        stressor: Stressor.fromJson(json["stressor"]),
        engagement: Engagement.fromJson(json["engagement"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "content": content,
        "type": type,
        "image_url": imageUrl,
        "created_at": createdAt,
        "created_at_formatted": createdAtFormatted,
        "user": user.toJson(),
        "stressor": stressor.toJson(),
        "engagement": engagement.toJson(),
      };
}

/// 🔹 User Info (inside post)
class User {
  final String id;
  final String username;
  final String avatar;
  final String? bio;
  final String? location;
  final int followersCount;
  final int postsCount;
  final bool isFollowing;
  final StressLevel? stressLevel;

  User({
    required this.id,
    required this.username,
    required this.avatar,
    this.bio,
    this.location,
    required this.followersCount,
    required this.postsCount,
    required this.isFollowing,
    this.stressLevel,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"] ?? '',
        username: json["username"] ?? '',
        avatar: json["avatar"] ?? '',
        bio: json["bio"],
        location: json["location"],
        followersCount: json["followers_count"] ?? 0,
        postsCount: json["posts_count"] ?? 0,
        isFollowing: json["is_following"] ?? false,
        stressLevel: json["stress_level"] == null
            ? null
            : StressLevel.fromJson(json["stress_level"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "avatar": avatar,
        "bio": bio,
        "location": location,
        "followers_count": followersCount,
        "posts_count": postsCount,
        "is_following": isFollowing,
        "stress_level": stressLevel?.toJson(),
      };
}

/// 🔹 Stressor info (inside post)
class Stressor {
  final String name;
  final String icon;
  final String color;

  Stressor({
    required this.name,
    required this.icon,
    required this.color,
  });

  factory Stressor.fromJson(Map<String, dynamic> json) => Stressor(
        name: json["name"] ?? '',
        icon: json["icon"] ?? '',
        color: json["color"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "icon": icon,
        "color": color,
      };
}

/// 🔹 Engagement info (likes/comments)
class Engagement {
  final int likesCount;
  final int commentsCount;
  final bool isLiked;

  Engagement({
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
  });

  factory Engagement.fromJson(Map<String, dynamic> json) => Engagement(
        likesCount: json["likes_count"] ?? 0,
        commentsCount: json["comments_count"] ?? 0,
        isLiked: json["is_liked"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "likes_count": likesCount,
        "comments_count": commentsCount,
        "is_liked": isLiked,
      };
}

/// 🔹 User Stress Level info
class StressLevel {
  final int levelNumber;
  final String emoji;
  final String description;
  final String color;
  final String theme;

  StressLevel({
    required this.levelNumber,
    required this.emoji,
    required this.description,
    required this.color,
    required this.theme,
  });

  factory StressLevel.fromJson(Map<String, dynamic> json) => StressLevel(
        levelNumber: json["level_number"] ?? 0,
        emoji: json["emoji"] ?? '',
        description: json["description"] ?? '',
        color: json["color"] ?? '',
        theme: json["theme"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "level_number": levelNumber,
        "emoji": emoji,
        "description": description,
        "color": color,
        "theme": theme,
      };
}

/// 🔹 Metadata for search results
class Metadata {
  final String query;
  final int totalResults;

  Metadata({
    required this.query,
    required this.totalResults,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
        query: json["query"] ?? '',
        totalResults: json["total_results"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "query": query,
        "total_results": totalResults,
      };
}
