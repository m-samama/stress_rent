class PostResponse {
  final bool? success;
  final String? message;
  final PostResult? result;

  PostResponse({this.success, this.message, this.result});

  factory PostResponse.fromJson(Map<String, dynamic> json) {
    return PostResponse(
      success: json['success'],
      message: json['message'],
      result:
          json['result'] != null ? PostResult.fromJson(json['result']) : null,
    );
  }
}

class PostResult {
  final Meta? meta;
  final List<Post>? post;

  PostResult({this.meta, this.post});

  factory PostResult.fromJson(Map<String, dynamic> json) {
    return PostResult(
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
      post: json['post'] != null
          ? List<Post>.from(json['post'].map((x) => Post.fromJson(x)))
          : [],
    );
  }
}

class Meta {
  final int? total;
  final int? page;
  final int? limit;
  final int? totalPages;

  Meta({this.total, this.page, this.limit, this.totalPages});

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
    );
  }
}



class Post {
  final String? id;
  final String? title; // backend se null aa raha hai (optional)
  final String? content; // ye actual description hai
  final String? stressorId;
  final String? type;
  final String? imageUrl;
  final String? createdAt;
  final String? updatedAt;
  final String? username;
  final String? avatar;

  Post({
    this.id,
    this.title,
    this.content,
    this.stressorId,
    this.type,
    this.imageUrl,
    this.createdAt,
    this.updatedAt,
    this.username,
    this.avatar,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'], // null ho sakta hai
      content: json['content'], // yaha data milega
      stressorId: json['stressor_id'],
      type: json['type'],
      imageUrl: json['image_url'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      username: json['username'],
      avatar: json['avatar'],
    );
  }
}

class Comment {
  final String? id;
  final String? content;
  final String? iconStyle;
  final User? user;
  final List<Reply>? replies;

  Comment({this.id, this.content, this.iconStyle, this.user, this.replies});

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      content: json['content'],
      iconStyle: json['iconStyle'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      replies: json['replies'] != null
          ? List<Reply>.from(json['replies'].map((x) => Reply.fromJson(x)))
          : [],
    );
  }
}

class Reply {
  final String? id;
  final String? content;
  final String? iconStyle;
  final String? createdAt;
  final User? user;

  Reply({this.id, this.content, this.iconStyle, this.createdAt, this.user});

  factory Reply.fromJson(Map<String, dynamic> json) {
    return Reply(
      id: json['id'],
      content: json['content'],
      iconStyle: json['iconStyle'],
      createdAt: json['createdAt'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class User {
  final String? id;
  final String? username;

  User({this.id, this.username});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
    );
  }
}

// ==============================
class CreatePostResponse {
  final int? status;
  final String? message;
  final PostData? data;

  CreatePostResponse({this.status, this.message, this.data});

  factory CreatePostResponse.fromJson(Map<String, dynamic> json) {
    return CreatePostResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? PostData.fromJson(json['data']) : null,
    );
  }
}

class PostData {
  final String? postId;

  PostData({this.postId});

  factory PostData.fromJson(Map<String, dynamic> json) {
    return PostData(
      postId: json['postId'] ?? json['id'], // ✅ fallback
    );
  }
}


class StressorPostsResponse {
  final int? status;
  final String? message;
  final List<Post>? data;

  StressorPostsResponse({this.status, this.message, this.data});

  factory StressorPostsResponse.fromJson(Map<String, dynamic> json) {
    return StressorPostsResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null
          ? List<Post>.from(json['data'].map((x) => Post.fromJson(x)))
          : [],
    );
  }
}






// class Post {
//   final String? id;
//   final String? title;
//   final String? description;
//   final String? iconStyle;
//   final String? createdAt;
//   final User? user;
//   final List<Comment>? comment;

//   Post({
//     this.id,
//     this.title,
//     this.description,
//     this.iconStyle,
//     this.createdAt,
//     this.user,
//     this.comment,
//   });

//   factory Post.fromJson(Map<String, dynamic> json) {
//     return Post(
//       id: json['id'],
//       title: json['title'],
//       description: json['description'],
//       iconStyle: json['iconStyle'],
//       createdAt: json['createdAt'],
//       user: json['user'] != null ? User.fromJson(json['user']) : null,
//       comment: json['comment'] != null
//           ? List<Comment>.from(json['comment'].map((x) => Comment.fromJson(x)))
//           : [],
//     );
//   }
// }