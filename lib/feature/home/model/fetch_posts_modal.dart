// class PostsResponse {
//   final int status;
//   final String message;
//   final List<PostItem> data;

//   PostsResponse({
//     required this.status,
//     required this.message,
//     required this.data,
//   });

//   factory PostsResponse.fromJson(Map<String, dynamic> json) {
//     return PostsResponse(
//       status: json['status'] ?? 0,
//       message: json['message'] ?? '',
//       data: (json['data'] as List<dynamic>)
//           .map((e) => PostItem.fromJson(e))
//           .toList(),
//     );
//   }
// }

// class PostItem {
//   final String?id;
//   final String? userId;
//   final String? title;
//   final String? stressorId;
//   final String? type;
//   final String? content;
//   final String? imageUrl;
//   final String? createdAt;
//   final String? updatedAt;
//   final String? username;
//   final String? avatar;
//   final String? stressorName;
//   final int likesCount;
//   final int commentsCount;

//   PostItem({
//     required this.id,
//     this.userId,
//     this.title,
//     this.stressorId,
//     this.type,
//     this.content,
//     this.imageUrl,
//     this.createdAt,
//     this.updatedAt,
//     this.username,
//     this.avatar,
//     this.stressorName,
//     this.likesCount = 0,
//     this.commentsCount = 0,
//   });

//   factory PostItem.fromJson(Map<String, dynamic> json) {
//     return PostItem(
//       id: json['id'] ?? '',
//       userId: json['userId'],
//       title: json['title'],
//       stressorId: json['stressor_id'],
//       type: json['type'],
//       content: json['content'],
//       imageUrl: json['image_url'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//       username: json['username'],
//       avatar: json['avatar'],
//       stressorName: json['stressor_name'],
//       likesCount: json['likes_count'] ?? 0,
//       commentsCount: json['comments_count'] ?? 0,
//     );
//   }
// }

class PostsResponse {
  final int status;
  final String message;
  final List<PostItem> data;

  PostsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory PostsResponse.fromJson(Map<String, dynamic> json) {
    return PostsResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => PostItem.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class PostItem {
  final String? id;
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
  final UserStressLevel? userStressLevel;
  final String? createdAtRelative; // add this line


  PostItem({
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
    this.userStressLevel,
    this.createdAtRelative,

    
  });

  factory PostItem.fromJson(Map<String, dynamic> json) {
    return PostItem(
      id: json['id'] ?? '',
      userId: json['userId'],
      title: json['title'],
      stressorId: json['stressor_id'],
      type: json['type'],
      content: json['content'],
      imageUrl: json['image_url'],
      createdAt: json['created_at'],
      createdAtRelative: json['created_at_relative'],
      updatedAt: json['updated_at'],
      username: json['username'],
      avatar: json['avatar'],
      stressorName: json['stressor_name'],
      stressorIcon: json['stressor_icon'],
      stressorColor: json['stressor_color'],
      likesCount: json['likes_count'] ?? 0,
      commentsCount: json['comments_count'] ?? 0,
      userStressLevel: json['user_stress_level'] != null
          ? UserStressLevel.fromJson(json['user_stress_level'])
          : null,
    );
  }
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
    return UserStressLevel(
      levelNumber: json['level_number'],
      emoji: json['emoji'],
      description: json['description'],
      color: json['color'],
      theme: json['theme'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'level_number': levelNumber,
      'emoji': emoji,
      'description': description,
      'color': color,
      'theme': theme,
    };
  }
}

class ReportUserResponse {
  final int status;
  final String message;
  final dynamic data;

  ReportUserResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory ReportUserResponse.fromJson(Map<String, dynamic> json) {
    return ReportUserResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data,
    };
  }
}
