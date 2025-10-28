import 'dart:convert' show jsonDecode;

class PostWithCommentsResponse {
  int? status;
  String? message;
  PostData? data;

  PostWithCommentsResponse({this.status, this.message, this.data});

  PostWithCommentsResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? PostData.fromJson(json['data']) : null;
  }
}

class PostData {
  PostModel? post;
  List<CommentModel> comments = [];

  PostData({this.post, required this.comments});

  PostData.fromJson(Map<String, dynamic> json) {
    post = json['post'] != null ? PostModel.fromJson(json['post']) : null;
    if (json['comments'] != null) {
      comments = <CommentModel>[];
      json['comments'].forEach((v) {
        comments.add(CommentModel.fromJson(v));
      });
    }
  }
}

class PostsListResponse {
  int? status;
  String? message;
  List<PostModel> data = [];

  PostsListResponse({this.status, this.message, required this.data});

  PostsListResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <PostModel>[];
      json['data'].forEach((v) {
        data.add(PostModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['status'] = status;
    map['message'] = message;
    map['data'] = data.map((v) => v.toJson()).toList();
    return map;
  }
}

class PostModel {
  String? id;
  String? userId;
  String? title;
  String? stressorId;
  String? clubId;
  String? type;
  String? content;
  String? imageUrl;
  String? relatedScene;
  String? episode;
  String? chapter;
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
  bool? userLiked;

  UserStressLevel? userStressLevel;

  PostModel({
    this.id,
    this.userId,
    this.title,
    this.stressorId,
    this.clubId,
    this.type,
    this.content,
    this.imageUrl,
    this.relatedScene,
    this.episode,
    this.chapter,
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
    this.userLiked,
    this.userStressLevel,
  });

  PostModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    title = json['title'];
    stressorId = json['stressor_id'];
    clubId = json['clubId'];
    type = json['type'];
    content = json['content'];
    imageUrl = json['image_url'];
    relatedScene = json['relatedScene'];
    episode = json['episode'];
    chapter = json['chapter'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    username = json['username'];
    avatar = json['avatar'];
    iconTheme = json['icon_theme'];
    stressorName = json['stressor_name'];
    stressorIcon = json['stressor_icon'];
    stressorColor = json['stressor_color'];
    likesCount = json['likes_count'];
    commentsCount = json['comments_count'];
    userLiked = json['user_liked'] ?? false;

    userStressLevel = json['user_stress_level'] != null
        ? UserStressLevel.fromJson(json['user_stress_level'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['id'] = id;
    map['userId'] = userId;
    map['title'] = title;
    map['stressor_id'] = stressorId;
    map['clubId'] = clubId;
    map['type'] = type;
    map['content'] = content;
    map['image_url'] = imageUrl;
    map['relatedScene'] = relatedScene;
    map['episode'] = episode;
    map['chapter'] = chapter;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['username'] = username;
    map['avatar'] = avatar;
    map['icon_theme'] = iconTheme;
    map['stressor_name'] = stressorName;
    map['stressor_icon'] = stressorIcon;
    map['stressor_color'] = stressorColor;
    map['likes_count'] = likesCount;
    map['user_liked'] = userLiked;
    map['comments_count'] = commentsCount;
    if (userStressLevel != null) {
      map['user_stress_level'] = userStressLevel!.toJson();
    }
    return map;
  }
}

class UserStressLevel {
  int? levelNumber;
  String? emoji;
  String? description;
  String? color;
  String? theme;

  UserStressLevel({
    this.levelNumber,
    this.emoji,
    this.description,
    this.color,
    this.theme,
  });

  UserStressLevel.fromJson(Map<String, dynamic> json) {
    levelNumber = json['level_number'];
    final rawEmoji = json['emoji']?.toString().trim() ?? '';

    if (rawEmoji.isNotEmpty) {
      if (rawEmoji.startsWith("http")) {
        emoji = rawEmoji; // ✅ It's an image URL
      } else {
        try {
          // ✅ Convert unicode text like "\uD83D\uDE0A" → 😊
          emoji = jsonDecode('"$rawEmoji"');
        } catch (e) {
          emoji = rawEmoji; // Already plain emoji
        }
      }
    } else {
      emoji = '';
    }

    description = json['description'];
    color = json['color'];
    theme = json['theme'];
  }

  Map<String, dynamic> toJson() => {
        "level_number": levelNumber,
        "emoji": emoji,
        "description": description,
        "color": color,
        "theme": theme,
      };
}

class CommentModel {
  String? id;
  String? postId;
  String? userId;
  String? content;
  String? parentId;
  String? createdAt;
  String? username;
  String? avatar;
  int? repliesCount;
  int? likesCount;
  int? dislikesCount;
  bool? userLiked;
  bool? userDisliked;
  String? updatedAt;
  String? iconTheme;

  List<CommentModel> replies;
  UserStressLevel? userStressLevel;

  CommentModel({
    this.id,
    this.postId,
    this.userId,
    this.content,
    this.parentId,
    this.createdAt,
    this.username,
    this.avatar,
    this.repliesCount,
    this.likesCount,
    this.dislikesCount,
    this.userLiked,
    this.userDisliked,
    this.userStressLevel,
    this.updatedAt,
    this.iconTheme,
    this.replies = const [],
  });

  CommentModel.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        postId = json['postId'],
        userId = json['userId'],
        content = json['content'],
        parentId = json['parentId'],
        createdAt = json['created_at'],
        username = json['username'],
        updatedAt = json['updated_at'],
        iconTheme = json['icon_theme'],
        avatar = json['avatar'],
        repliesCount = json['replies_count'] ?? 0,
        likesCount = json['likes_count'] is int
            ? json['likes_count']
            : int.tryParse("${json['likes_count']}") ?? 0,
        dislikesCount = json['dislikes_count'] is int
            ? json['dislikes_count']
            : int.tryParse("${json['dislikes_count']}") ?? 0,
        userLiked = json['user_liked'] ?? false,
        userDisliked = json['user_disliked'] ?? false,
        userStressLevel = json['user_stress_level'] != null
            ? UserStressLevel.fromJson(json['user_stress_level'])
            : null,
        replies = (json['replies'] != null)
            ? List<CommentModel>.from(
                json['replies'].map((x) => CommentModel.fromJson(x)))
            : [];

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "postId": postId,
      "userId": userId,
      "content": content,
      "parentId": parentId,
      "created_at": createdAt,
      "username": username,
      "avatar": avatar,
      "replies_count": repliesCount,
      "likes_count": likesCount,
      "dislikes_count": dislikesCount,
      "user_liked": userLiked,
      "updated_at": updatedAt,
      "icon_theme": iconTheme,
      "user_disliked": userDisliked,
      "replies": replies.map((r) => r.toJson()).toList(),
      if (userStressLevel != null)
        "user_stress_level": userStressLevel!.toJson(),
    };
  }
}

class CreateCommentModel {
  final String? postId;
  final String? content;

  CreateCommentModel({
    this.postId,
    this.content,
  });

  Map<String, dynamic> toJson() {
    return {
      'postId': postId,
      'content': content,
    };
  }

  factory CreateCommentModel.fromJson(Map<String, dynamic> json) {
    return CreateCommentModel(
      postId: json['postId'],
      content: json['content'],
    );
  }
}

class CreateCommentRequest {
  final String postId;
  final String content;
  final String? parentId;

  CreateCommentRequest({
    required this.postId,
    required this.content,
    this.parentId,
  });

  Map<String, dynamic> toJson() {
    final data = {
      "postId": postId,
      "content": content,
    };

    // ✅ Safe null check
    if (parentId != null && parentId!.isNotEmpty) {
      data["parentId"] = parentId!;
    }

    return data;
  }
}
