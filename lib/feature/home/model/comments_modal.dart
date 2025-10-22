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

class PostModel {
  String? id;
  String? userId;
  String? title;
  String? stressorId;
  String? type;
  String? content;
  String? imageUrl;
  String? username;
  String? avatar;
  String? stressorName;
  String? createdAt;
  int? likesCount;
  int? commentsCount;
  bool? userLiked;

  PostModel({
    this.id,
    this.userId,
    this.title,
    this.stressorId,
    this.type,
    this.content,
    this.imageUrl,
    this.username,
    this.avatar,
    this.stressorName,
    this.createdAt,
    this.likesCount,
    this.commentsCount,
    this.userLiked,
  });

  PostModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    title = json['title'];
    stressorId = json['stressor_id'];
    type = json['type'];
    content = json['content'];
    imageUrl = json['image_url'];
    username = json['username'];
    avatar = json['avatar'];
    stressorName = json['stressor_name'];
    createdAt = json['created_at'];
    likesCount = json['likes_count'];
    commentsCount = json['comments_count'];
    userLiked = json['user_liked'];
  }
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
  List<CommentModel> replies = [];

  // NEW fields for like/dislike support
  int? likesCount;
  int? dislikesCount;
  bool? userLiked;
  bool? userDisliked;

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
    required this.replies,
  });

  CommentModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    postId = json['postId'];
    userId = json['userId'];
    content = json['content'];
    parentId = json['parentId'];
    createdAt = json['created_at'];
    username = json['username'];
    avatar = json['avatar'];
    repliesCount = json['replies_count'];

    // parse likes/dislikes (use null-aware defaults)
    likesCount = (json['likes_count'] is int) ? json['likes_count'] : (json['likes_count'] != null ? int.tryParse("${json['likes_count']}") : 0);
    dislikesCount = (json['dislikes_count'] is int) ? json['dislikes_count'] : (json['dislikes_count'] != null ? int.tryParse("${json['dislikes_count']}") : 0);
    userLiked = json['user_liked'] ?? false;
    userDisliked = json['user_disliked'] ?? false;

    if (json['replies'] != null) {
      replies = <CommentModel>[];
      json['replies'].forEach((v) {
        replies.add(CommentModel.fromJson(v));
      });
    }
  }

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
      "user_disliked": userDisliked,
      "replies": replies.map((r) => r.toJson()).toList(),
    };
  }
}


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
//   List<CommentModel> replies = [];

//   CommentModel(
//       {this.id,
//       this.postId,
//       this.userId,
//       this.content,
//       this.parentId,
//       this.createdAt,
//       this.username,
//       this.avatar,
//       this.repliesCount,
//       required this.replies});

//   CommentModel.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     postId = json['postId'];
//     userId = json['userId'];
//     content = json['content'];
//     parentId = json['parentId'];
//     createdAt = json['created_at'];
//     username = json['username'];
//     avatar = json['avatar'];
//     repliesCount = json['replies_count'];
//     if (json['replies'] != null) {
//       replies = <CommentModel>[];
//       json['replies'].forEach((v) {
//         replies.add(CommentModel.fromJson(v));
//       });
//     }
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
