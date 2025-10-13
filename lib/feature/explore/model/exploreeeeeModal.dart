import 'dart:convert';

StressorResult1 stressorResultFromJson(String str) =>
    StressorResult1.fromJson(json.decode(str));

class StressorResult1 {
  int? status;
  String? message;
  List<Stressor1>? stressor;

  StressorResult1({this.status, this.message, this.stressor});

  factory StressorResult1.fromJson(Map<String, dynamic> json) =>
      StressorResult1(
        status: json["status"],
        message: json["message"],
        stressor: json["data"] == null
            ? []
            : List<Stressor1>.from(
                json["data"].map((x) => Stressor1.fromJson(x))),
      );
}

class Stressor1 {
  String? id;
  String? name;
  String? icon;
  String? color;
  String? description;

  Stressor1({this.id, this.name, this.icon, this.color, this.description});

  factory Stressor1.fromJson(Map<String, dynamic> json) => Stressor1(
        id: json["id"],
        name: json["name"],
        icon: json["icon"],
        color: json["color"],
        description: json["description"],
      );
}

// ✅ Updated post model for flat list response
class PostItemResponse1 {
  int? status;
  String? message;
  List<Post1>? data;

  PostItemResponse1({this.status, this.message, this.data});

  factory PostItemResponse1.fromJson(Map<String, dynamic> json) =>
      PostItemResponse1(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Post1>.from(json["data"].map((x) => Post1.fromJson(x))),
      );
}

class Post1 {
  String? id;
  String? userId;
  String? title;
  String? stressorId;
  String? clubId;
  String? type;
  String? content;
  String? imageUrl;
  String? createdAt;
  String? updatedAt;
  String? username;
  String? avatar;
  int? likesCount;
  int? commentsCount;

  Post1({
    this.id,
    this.userId,
    this.title,
    this.stressorId,
    this.clubId,
    this.type,
    this.content,
    this.imageUrl,
    this.createdAt,
    this.updatedAt,
    this.username,
    this.avatar,
    this.likesCount,
    this.commentsCount,
  });

  factory Post1.fromJson(Map<String, dynamic> json) => Post1(
        id: json["id"],
        userId: json["userId"],
        title: json["title"],
        stressorId: json["stressor_id"],
        clubId: json["clubId"],
        type: json["type"],
        content: json["content"],
        imageUrl: json["image_url"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        username: json["username"],
        avatar: json["avatar"],
        likesCount: json["likes_count"] ?? 0,
        commentsCount: json["comments_count"] ?? 0,
      );
}
