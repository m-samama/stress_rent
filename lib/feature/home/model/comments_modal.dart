import 'dart:convert' show jsonDecode;

import 'dart:convert';

class PostsListResponse {
  int? status;
  String? message;
  List<PostModel> data;

  PostsListResponse({
    this.status,
    this.message,
    List<PostModel>? data,
  }) : data = data ?? [];

  factory PostsListResponse.fromJson(Map<String, dynamic> json) {
    return PostsListResponse(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => PostModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data.map((v) => v.toJson()).toList(),
      };
}

class PostWithCommentsResponse {
  final int? status;
  final String? message;
  final PostData? data;

  PostWithCommentsResponse({
    this.status,
    this.message,
    this.data,
  });

  factory PostWithCommentsResponse.fromJson(Map<String, dynamic> json) {
    return PostWithCommentsResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? PostData.fromJson(json['data']) : null,
    );
  }
}

class PostData {
  final PostModel? post;
  final List<CommentModel> comments;

  PostData({
    this.post,
    required this.comments,
  });

  factory PostData.fromJson(Map<String, dynamic> json) {
    return PostData(
      post: json['post'] != null ? PostModel.fromJson(json['post']) : null,
      comments: (json['comments'] as List<dynamic>?)
              ?.map((e) => CommentModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class PostModel {
  final String? id;
  final String? userId;
  final String? title;
  final String? stressorId;
  final String? clubId;
  final String? type;
  final String? content;
  final String? imageUrl;
  final String? relatedScene;
  final String? episode;
  final String? chapter;
  final String? createdAt;
  final String? updatedAt;
  final String? username;
  final String? avatar;
  final String? iconTheme;
  final String? stressorName;
  final String? stressorIcon;
  final String? stressorColor;
  final int? likesCount;
  final int? commentsCount;
  final bool? userLiked;
  final UserStressLevel? userStressLevel;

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

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      userId: json['userId'],
      title: json['title'],
      stressorId: json['stressor_id'],
      clubId: json['clubId'],
      type: json['type'],
      content: json['content'],
      imageUrl: json['image_url'],
      relatedScene: json['relatedScene'],
      episode: json['episode'],
      chapter: json['chapter'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      username: json['username'],
      avatar: json['avatar'],
      iconTheme: json['icon_theme'],
      stressorName: json['stressor_name'],
      stressorIcon: json['stressor_icon'],
      stressorColor: json['stressor_color'],
      likesCount: json['likes_count'] ?? 0,
      commentsCount: json['comments_count'] ?? 0,
      userLiked: json['user_liked'] ?? false,
      userStressLevel: json['user_stress_level'] != null
          ? UserStressLevel.fromJson(json['user_stress_level'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "title": title,
        "stressor_id": stressorId,
        "clubId": clubId,
        "type": type,
        "content": content,
        "image_url": imageUrl,
        "relatedScene": relatedScene,
        "episode": episode,
        "chapter": chapter,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "username": username,
        "avatar": avatar,
        "icon_theme": iconTheme,
        "stressor_name": stressorName,
        "stressor_icon": stressorIcon,
        "stressor_color": stressorColor,
        "likes_count": likesCount,
        "comments_count": commentsCount,
        "user_liked": userLiked,
        if (userStressLevel != null)
          "user_stress_level": userStressLevel!.toJson(),
      };
}

class CommentModel {
  final String? id;
  final String? postId;
  final String? userId;
  final String? content;
  final String? parentId;
  final String? createdAt;
  final String? updatedAt;
  final String? username;
  final String? avatar;
  final String? iconTheme;
  final int? repliesCount;
  final int? likesCount;
  final int? dislikesCount;
  final bool? userLiked;
  final bool? userDisliked;
  final List<CommentModel> replies;
  final UserStressLevel? userStressLevel;

  CommentModel({
    this.id,
    this.postId,
    this.userId,
    this.content,
    this.parentId,
    this.createdAt,
    this.updatedAt,
    this.username,
    this.avatar,
    this.iconTheme,
    this.repliesCount,
    this.likesCount,
    this.dislikesCount,
    this.userLiked,
    this.userDisliked,
    this.replies = const [],
    this.userStressLevel,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      postId: json['postId'],
      userId: json['userId'],
      content: json['content'],
      parentId: json['parentId'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      username: json['username'],
      avatar: json['avatar'],
      iconTheme: json['icon_theme'],
      repliesCount: json['replies_count'] ?? 0,
      likesCount: json['likes_count'] ?? 0,
      dislikesCount: json['dislikes_count'] ?? 0,
      userLiked: json['user_liked'] ?? false,
      userDisliked: json['user_disliked'] ?? false,
      userStressLevel: json['user_stress_level'] != null
          ? UserStressLevel.fromJson(json['user_stress_level'])
          : null,
      replies: (json['replies'] as List<dynamic>?)
              ?.map((e) => CommentModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "postId": postId,
        "userId": userId,
        "content": content,
        "parentId": parentId,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "username": username,
        "avatar": avatar,
        "icon_theme": iconTheme,
        "replies_count": repliesCount,
        "likes_count": likesCount,
        "dislikes_count": dislikesCount,
        "user_liked": userLiked,
        "user_disliked": userDisliked,
        "replies": replies.map((r) => r.toJson()).toList(),
        if (userStressLevel != null)
          "user_stress_level": userStressLevel!.toJson(),
      };
}

class UserStressLevel {
  final int? levelNumber;
  final String? emoji;
  final String? description;
  final String? color;
  final String? theme;

  UserStressLevel({
    this.levelNumber,
    this.emoji,
    this.description,
    this.color,
    this.theme,
  });

  factory UserStressLevel.fromJson(Map<String, dynamic> json) {
    final rawEmoji = json['emoji']?.toString().trim() ?? '';

    String? emoji;
    if (rawEmoji.isNotEmpty) {
      if (rawEmoji.startsWith("http")) {
        emoji = rawEmoji; // Image URL
      } else {
        try {
          emoji = jsonDecode('"$rawEmoji"'); // Convert Unicode like "\uD83D"
        } catch (_) {
          emoji = rawEmoji;
        }
      }
    }

    return UserStressLevel(
      levelNumber: json['level_number'],
      emoji: emoji,
      description: json['description'],
      color: json['color'],
      theme: json['theme'],
    );
  }

  Map<String, dynamic> toJson() => {
        "level_number": levelNumber,
        "emoji": emoji,
        "description": description,
        "color": color,
        "theme": theme,
      };
}

// class PostWithCommentsResponse {
//   int? status;
//   String? message;
//   PostData? data;

//   PostWithCommentsResponse({this.status, this.message, this.data});

//   PostWithCommentsResponse.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     message = json['message'];
//     data = json['data'] != null ? PostData.fromJson(json['data']) : null;
//   }
// }

// class PostData {
//   PostModel? post;
//   List<CommentModel> comments = [];

//   PostData({this.post, required this.comments});

//   PostData.fromJson(Map<String, dynamic> json) {
//     post = json['post'] != null ? PostModel.fromJson(json['post']) : null;
//     if (json['comments'] != null) {
//       comments = <CommentModel>[];
//       json['comments'].forEach((v) {
//         comments.add(CommentModel.fromJson(v));
//       });
//     }
//   }
// }

// class PostsListResponse {
//   int? status;
//   String? message;
//   List<PostModel> data = [];

//   PostsListResponse({this.status, this.message, required this.data});

//   PostsListResponse.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     message = json['message'];
//     if (json['data'] != null) {
//       data = <PostModel>[];
//       json['data'].forEach((v) {
//         data.add(PostModel.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     map['status'] = status;
//     map['message'] = message;
//     map['data'] = data.map((v) => v.toJson()).toList();
//     return map;
//   }
// }

// class PostModel {
//   String? id;
//   String? userId;
//   String? title;
//   String? stressorId;
//   String? clubId;
//   String? type;
//   String? content;
//   String? imageUrl;
//   String? relatedScene;
//   String? episode;
//   String? chapter;
//   String? createdAt;
//   String? updatedAt;
//   String? username;
//   String? avatar;
//   String? iconTheme;
//   String? stressorName;
//   String? stressorIcon;
//   String? stressorColor;
//   int? likesCount;
//   int? commentsCount;
//   bool? userLiked;

//   UserStressLevel? userStressLevel;

//   PostModel({
//     this.id,
//     this.userId,
//     this.title,
//     this.stressorId,
//     this.clubId,
//     this.type,
//     this.content,
//     this.imageUrl,
//     this.relatedScene,
//     this.episode,
//     this.chapter,
//     this.createdAt,
//     this.updatedAt,
//     this.username,
//     this.avatar,
//     this.iconTheme,
//     this.stressorName,
//     this.stressorIcon,
//     this.stressorColor,
//     this.likesCount,
//     this.commentsCount,
//     this.userLiked,
//     this.userStressLevel,
//   });

//   PostModel.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     userId = json['userId'];
//     title = json['title'];
//     stressorId = json['stressor_id'];
//     clubId = json['clubId'];
//     type = json['type'];
//     content = json['content'];
//     imageUrl = json['image_url'];
//     relatedScene = json['relatedScene'];
//     episode = json['episode'];
//     chapter = json['chapter'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     username = json['username'];
//     avatar = json['avatar'];
//     iconTheme = json['icon_theme'];
//     stressorName = json['stressor_name'];
//     stressorIcon = json['stressor_icon'];
//     stressorColor = json['stressor_color'];
//     likesCount = json['likes_count'];
//     commentsCount = json['comments_count'];
//     userLiked = json['user_liked'] ?? false;

//     userStressLevel = json['user_stress_level'] != null
//         ? UserStressLevel.fromJson(json['user_stress_level'])
//         : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     map['id'] = id;
//     map['userId'] = userId;
//     map['title'] = title;
//     map['stressor_id'] = stressorId;
//     map['clubId'] = clubId;
//     map['type'] = type;
//     map['content'] = content;
//     map['image_url'] = imageUrl;
//     map['relatedScene'] = relatedScene;
//     map['episode'] = episode;
//     map['chapter'] = chapter;
//     map['created_at'] = createdAt;
//     map['updated_at'] = updatedAt;
//     map['username'] = username;
//     map['avatar'] = avatar;
//     map['icon_theme'] = iconTheme;
//     map['stressor_name'] = stressorName;
//     map['stressor_icon'] = stressorIcon;
//     map['stressor_color'] = stressorColor;
//     map['likes_count'] = likesCount;
//     map['user_liked'] = userLiked;
//     map['comments_count'] = commentsCount;
//     if (userStressLevel != null) {
//       map['user_stress_level'] = userStressLevel!.toJson();
//     }
//     return map;
//   }
// }

// class UserStressLevel {
//   int? levelNumber;
//   String? emoji;
//   String? description;
//   String? color;
//   String? theme;

//   UserStressLevel({
//     this.levelNumber,
//     this.emoji,
//     this.description,
//     this.color,
//     this.theme,
//   });

//   UserStressLevel.fromJson(Map<String, dynamic> json) {
//     levelNumber = json['level_number'];
//     final rawEmoji = json['emoji']?.toString().trim() ?? '';

//     if (rawEmoji.isNotEmpty) {
//       if (rawEmoji.startsWith("http")) {
//         emoji = rawEmoji; // ✅ It's an image URL
//       } else {
//         try {
//           // ✅ Convert unicode text like "\uD83D\uDE0A" → 😊
//           emoji = jsonDecode('"$rawEmoji"');
//         } catch (e) {
//           emoji = rawEmoji; // Already plain emoji
//         }
//       }
//     } else {
//       emoji = '';
//     }

//     description = json['description'];
//     color = json['color'];
//     theme = json['theme'];
//   }

//   Map<String, dynamic> toJson() => {
//         "level_number": levelNumber,
//         "emoji": emoji,
//         "description": description,
//         "color": color,
//         "theme": theme,
//       };
// }

// class CommentModel {
//   String? id;
//   String? postId;
//   String? userId;
//   String? content;
//   String? parentId;
//   String? createdAt;
//   String? username;
//   String? avatar;
//   int? repliesCount;
//   int? likesCount;
//   int? dislikesCount;
//   bool? userLiked;
//   bool? userDisliked;
//   String? updatedAt;
//   String? iconTheme;

//   List<CommentModel> replies;
//   UserStressLevel? userStressLevel;

//   CommentModel({
//     this.id,
//     this.postId,
//     this.userId,
//     this.content,
//     this.parentId,
//     this.createdAt,
//     this.username,
//     this.avatar,
//     this.repliesCount,
//     this.likesCount,
//     this.dislikesCount,
//     this.userLiked,
//     this.userDisliked,
//     this.userStressLevel,
//     this.updatedAt,
//     this.iconTheme,
//     this.replies = const [],
//   });

//   CommentModel.fromJson(Map<String, dynamic> json)
//       : id = json['id'],
//         postId = json['postId'],
//         userId = json['userId'],
//         content = json['content'],
//         parentId = json['parentId'],
//         createdAt = json['created_at'],
//         username = json['username'],
//         updatedAt = json['updated_at'],
//         iconTheme = json['icon_theme'],
//         avatar = json['avatar'],
//         repliesCount = json['replies_count'] ?? 0,
//         likesCount = json['likes_count'] is int
//             ? json['likes_count']
//             : int.tryParse("${json['likes_count']}") ?? 0,
//         dislikesCount = json['dislikes_count'] is int
//             ? json['dislikes_count']
//             : int.tryParse("${json['dislikes_count']}") ?? 0,
//         userLiked = json['user_liked'] ?? false,
//         userDisliked = json['user_disliked'] ?? false,
//         userStressLevel = json['user_stress_level'] != null
//             ? UserStressLevel.fromJson(json['user_stress_level'])
//             : null,
//         replies = (json['replies'] != null)
//             ? List<CommentModel>.from(
//                 json['replies'].map((x) => CommentModel.fromJson(x)))
//             : [];

//   Map<String, dynamic> toJson() {
//     return {
//       "id": id,
//       "postId": postId,
//       "userId": userId,
//       "content": content,
//       "parentId": parentId,
//       "created_at": createdAt,
//       "username": username,
//       "avatar": avatar,
//       "replies_count": repliesCount,
//       "likes_count": likesCount,
//       "dislikes_count": dislikesCount,
//       "user_liked": userLiked,
//       "updated_at": updatedAt,
//       "icon_theme": iconTheme,
//       "user_disliked": userDisliked,
//       "replies": replies.map((r) => r.toJson()).toList(),
//       if (userStressLevel != null)
//         "user_stress_level": userStressLevel!.toJson(),
//     };
//   }
// }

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


/// like dislike post modal
// class LikePostResponse {
//   final int? status;
//   final String? message;
//   final LikeData? data;

//   LikePostResponse({
//     this.status,
//     this.message,
//     this.data,
//   });

//   factory LikePostResponse.fromJson(Map<String, dynamic> json) {
//     return LikePostResponse(
//       status: json['status'],
//       message: json['message'],
//       data:
//           json['data'] != null ? LikeData.fromJson(json['data']) : null,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'status': status,
//       'message': message,
//       'data': data?.toJson(),
//     };
//   }
// }

// class LikeData {
//   final bool? liked;

//   LikeData({this.liked});

//   factory LikeData.fromJson(Map<String, dynamic> json) {
//     return LikeData(liked: json['liked']);
//   }

//   Map<String, dynamic> toJson() {
//     return {'liked': liked};
//   }
// }



class LikeResponse {
  final int? status;
  final String? message;
  final LikeData? data;

  LikeResponse({this.status, this.message, this.data});

  factory LikeResponse.fromJson(Map<String, dynamic> json) {
    return LikeResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? LikeData.fromJson(json['data']) : null,
    );
  }
}

class LikeData {
  final bool? liked;

  LikeData({this.liked});

  factory LikeData.fromJson(Map<String, dynamic> json) {
    return LikeData(liked: json['liked']);
  }
}

