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

PostItemResponse1 postItemResponse1FromJson(String str) =>
    PostItemResponse1.fromJson(json.decode(str));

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
  String? iconTheme;
  String? stressorName;
  String? stressorIcon;
  String? stressorColor;
  int? likesCount;
  int? commentsCount;
  bool? isLiked;
  UserStressLevel1? userStressLevel;
   final String? createdAtRelative; 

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
    this.iconTheme,
    this.stressorName,
    this.stressorIcon,
    this.stressorColor,
    this.likesCount,
    this.commentsCount,
    this.isLiked,
    this.userStressLevel,
     this.createdAtRelative,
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
         createdAtRelative: json['created_at_relative'],
        updatedAt: json["updated_at"],
        username: json["username"],
        avatar: json["avatar"],
        iconTheme: json["icon_theme"],
        stressorName: json["stressor_name"],
        stressorIcon: json["stressor_icon"],
        stressorColor: json["stressor_color"],
        likesCount: json["likes_count"] ?? 0,
        commentsCount: json["comments_count"] ?? 0,
        isLiked: json["is_liked"] ?? false,
        userStressLevel: json["user_stress_level"] == null
            ? null
            : UserStressLevel1.fromJson(json["user_stress_level"]),
      );
}

class UserStressLevel1 {
  int? levelNumber;
  String? emoji;
  String? description;
  String? color;
  String? theme;

  UserStressLevel1({
    this.levelNumber,
    this.emoji,
    this.description,
    this.color,
    this.theme,
  });

  factory UserStressLevel1.fromJson(Map<String, dynamic> json) =>
      UserStressLevel1(
        levelNumber: json["level_number"],
        emoji: json["emoji"],
        description: json["description"],
        color: json["color"],
        theme: json["theme"],
      );
}
