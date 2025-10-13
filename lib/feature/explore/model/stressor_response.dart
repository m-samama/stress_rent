import 'package:stress_rant/feature/home/model/post_response.dart';

class StressorResponse {
  final bool success;
  final String message;
  final StressorResult result;

  StressorResponse({
    required this.success,
    required this.message,
    required this.result,
  });

  factory StressorResponse.fromJson(Map<String, dynamic> json) {
    return StressorResponse(
      success: json['success'],
      message: json['message'],
      result: StressorResult.fromJson(json['result']),
    );
  }
}

class Meta {
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  Meta({
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
    );
  }
}

class StressorResult {
  // final Meta meta;
  // final List<Stressor> stressor;
  final int status;
  final String message;
  final List<Stressor> stressor;

  StressorResult({
    required this.status,
    required this.message,
    required this.stressor,
    // required this.meta,
    // required this.stressor,
  });

  factory StressorResult.fromJson(Map<String, dynamic> json) {
    return StressorResult(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      stressor: (json['data'] as List<dynamic>? ?? [])
          .map((item) => Stressor.fromJson(item))
          .toList(),
    );
  }
}

class Stressor {
  final String id;
  final String name;
  final String icon;
  final String color;
  final String description;

  Stressor({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.description,
  });

  factory Stressor.fromJson(Map<String, dynamic> json) {
    return Stressor(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
      color: json['color'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

////
class PostItemResponse {
  final int status;
  final String message;
  final StressorData? stressor;

  PostItemResponse({
    required this.status,
    required this.message,
    this.stressor,
  });

  factory PostItemResponse.fromJson(Map<String, dynamic> json) {
    return PostItemResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      stressor: json['stressor'] != null
          ? StressorData.fromJson(json['stressor'])
          : null,
    );
  }
}

class StressorData {
  final String id;
  final String name;
  final String? icon;
  final String? color;
  final String? description;
  final List<Post> post;

  StressorData({
    required this.id,
    required this.name,
    this.icon,
    this.color,
    this.description,
    required this.post,
  });

  factory StressorData.fromJson(Map<String, dynamic> json) {
    return StressorData(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'],
      color: json['color'],
      description: json['description'],
      post: (json['post'] as List<dynamic>? ?? [])
          .map((e) => Post.fromJson(e))
          .toList(),
    );
  }
}


class PostItems {
  final String id;
  final String? userId;
  final String? title;
  final String? stressorId;
  final String? type;
  final String? content;
  final String? imageUrl;
  final String? createdAt;
  final String? updatedAt;
  final String? username;
  final String? avatar;
  final String? stressorName;
  final String? stressorIcon;
  final String? stressorColor;
  final int likesCount;
  final int commentsCount;

  PostItems({
    required this.id,
    this.userId,
    this.title,
    this.stressorId,
    this.type,
    this.content,
    this.imageUrl,
    this.createdAt,
    this.updatedAt,
    this.username,
    this.avatar,
    this.stressorName,
    this.stressorIcon,
    this.stressorColor,
    this.likesCount = 0,
    this.commentsCount = 0,
  });

  factory PostItems.fromJson(Map<String, dynamic> json) {
    return PostItems(
      id: json['id'] ?? '',
      userId: json['userId'],
      title: json['title'],
      stressorId: json['stressor_id'],
      type: json['type'],
      content: json['content'],
      imageUrl: json['image_url'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      username: json['username'],
      avatar: json['avatar'],
      stressorName: json['stressor_name'],
      stressorIcon: json['stressor_icon'],
      stressorColor: json['stressor_color'],
      likesCount: json['likes_count'] ?? 0,
      commentsCount: json['comments_count'] ?? 0,
    );
  }
}
