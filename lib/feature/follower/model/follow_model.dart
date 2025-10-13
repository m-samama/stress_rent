class FollowResponse {
  final int? status;
  final String? message;
  final List<FollowUser>? data;

  FollowResponse({this.status, this.message, this.data});

  factory FollowResponse.fromJson(Map<String, dynamic> json) {
    return FollowResponse(
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => FollowUser.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class FollowUser {
  final String? id;
  final String? username;
  final String? avatar;
  final String? bio;
  final bool? isFollowing;

  FollowUser({this.id, this.username, this.avatar, this.bio, this.isFollowing});

  factory FollowUser.fromJson(Map<String, dynamic> json) {
    return FollowUser(
      id: json['id'] as String?,
      username: json['username'] as String?,
      avatar: json['avatar'] as String?,
      bio: json['bio'] as String?,
      isFollowing: json['isFollowing'] as bool?,
    );
  }
}


// class FollowResponse {
//   final bool? success;
//   final String? message;
//   final FollowResult? result;

//   FollowResponse({this.success, this.message, this.result});

//   factory FollowResponse.fromJson(Map<String, dynamic> json) {
//     return FollowResponse(
//       success: json['success'] as bool?,
//       message: json['message'] as String?,
//       result: json['result'] != null ? FollowResult.fromJson(json['result'] as Map<String, dynamic>) : null,
//     );
//   }
// }

// class FollowResult {
//   final List<Follow>? follow;

//   FollowResult({this.follow});

//   factory FollowResult.fromJson(Map<String, dynamic> json) {
//     return FollowResult(
//       follow: json['follow'] != null
//           ? List<Follow>.from((json['follow'] as List<dynamic>).map((x) => Follow.fromJson(x as Map<String, dynamic>)))
//           : [],
//     );
//   }
// }

// class Follow {
//   final String? id;
//   final String? status;
//   final User? follower;
//   final User? following;

//   Follow({this.id, this.status, this.follower, this.following});

//   factory Follow.fromJson(Map<String, dynamic> json) {
//     return Follow(
//       id: json['id'] as String?,
//       status: json['status'] as String?,
//       follower: json['follower'] != null ? User.fromJson(json['follower'] as Map<String, dynamic>) : null,
//       following: json['following'] != null ? User.fromJson(json['following'] as Map<String, dynamic>) : null,
//     );
//   }
// }

// class User {
//   final String? id;
//   final String? username;
//   final String? avatar;
//   final String? coverPhoto;
//   final String? email;

//   User({this.id, this.username, this.avatar, this.coverPhoto, this.email});

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'] as String?,
//       username: json['username'] as String? ?? 'Unknown',
//       avatar: json['avatar'] as String?,
//       coverPhoto: json['coverPhoto'] as String?,
//       email: json['email'] as String? ?? '',
//     );
//   }
// }