// class UsersProfileResponse {
//   final int status;
//   final String message;
//   final UsersProfile? data;

//   UsersProfileResponse({
//     required this.status,
//     required this.message,
//     required this.data,
//   });

//   factory UsersProfileResponse.fromJson(Map<String, dynamic> json) {
//     return UsersProfileResponse(
//       status: json['status'] ?? 0,
//       message: json['message'] ?? '',
//       data: json['data'] != null ? UsersProfile.fromJson(json['data']) : null,
//     );
//   }
// }

// class UsersProfile {
//   final String id;
//   final String username;
//   final String? email;
//   final String? avatar;
//   final String? bio;
//   final String? location;
//   final String? phoneNo;
//   final String? dob;
//   final String createdAt;
//   final Stat? stats;

//   UsersProfile({
//     required this.id,
//     required this.username,
//     this.email,
//     this.avatar,
//     this.bio,
//     this.location,
//     this.phoneNo,
//     this.dob,
//     required this.createdAt,
//     this.stats,
//   });

//   factory UsersProfile.fromJson(Map<String, dynamic> json) {
//     return UsersProfile(
//       id: json['id'] ?? '',
//       username: json['username'] ?? '',
//       email: json['email'],
//       avatar: json['avatar'],
//       bio: json['bio'],
//       location: json['location'],
//       phoneNo: json['phoneNo'],
//       dob: json['dob'],
//       createdAt: json['created_at'] ?? '',
//       stats: json['stats'] != null ? Stat.fromJson(json['stats']) : null,
//     );
//   }
// }

// class Stat {
//   final int followers;
//   final int following;
//   final int posts;

//   Stat({
//     required this.followers,
//     required this.following,
//     required this.posts,
//   });

//   factory Stat.fromJson(Map<String, dynamic> json) {
//     return Stat(
//       followers: json['followers'] ?? 0,
//       following: json['following'] ?? 0,
//       posts: json['posts'] ?? 0,
//     );
//   }
// }



class UsersProfileResponse {
  final int? status;
  final String? message;
  final UsersProfile? data;

  UsersProfileResponse({
    this.status,
    this.message,
    this.data,
  });

  factory UsersProfileResponse.fromJson(Map<String, dynamic> json) {
    return UsersProfileResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? UsersProfile.fromJson(json['data']) : null,
    );
  }
}

class UsersProfile {
  final String? id;
  final String? username;
  final String? email;
  final String? avatar;
  final String? bio;
  final String? location;
  final String? phoneNo;
  final String? dob;
  final String? createdAt;
  final Stats? stats;
  final List<UserFollower>? followersList;
  final List<UserFollower>? followingList;
  final List<UserPost>? posts;

  UsersProfile({
    this.id,
    this.username,
    this.email,
    this.avatar,
    this.bio,
    this.location,
    this.phoneNo,
    this.dob,
    this.createdAt,
    this.stats,
    this.followersList,
    this.followingList,
    this.posts,
  });

  factory UsersProfile.fromJson(Map<String, dynamic> json) {
    return UsersProfile(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      avatar: json['avatar'],
      bio: json['bio'],
      location: json['location'],
      phoneNo: json['phoneNo'],
      dob: json['dob'],
      createdAt: json['created_at'],
      stats: json['stats'] != null ? Stats.fromJson(json['stats']) : null,
      followersList: (json['followers_list'] as List?)
              ?.map((e) => UserFollower.fromJson(e))
              .toList() ??
          [],
      followingList: (json['following_list'] as List?)
              ?.map((e) => UserFollower.fromJson(e))
              .toList() ??
          [],
      posts: (json['posts'] as List?)
              ?.map((e) => UserPost.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Stats {
  final int? followers;
  final int? following;
  final int? posts;

  Stats({this.followers, this.following, this.posts});

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      followers: json['followers'],
      following: json['following'],
      posts: json['posts'],
    );
  }
}

class UserFollower {
  final String? id;
  final String? username;
  final String? avatar;
  final String? bio;
  final String? location;
  final String? followedAt;
  final int? postCount;
  final int? mutualFollowers;
  final bool? isFollowingBack;

  UserFollower({
    this.id,
    this.username,
    this.avatar,
    this.bio,
    this.location,
    this.followedAt,
    this.postCount,
    this.mutualFollowers,
    this.isFollowingBack,
  });

  factory UserFollower.fromJson(Map<String, dynamic> json) {
    return UserFollower(
      id: json['id'],
      username: json['username'],
      avatar: json['avatar'],
      bio: json['bio'],
      location: json['location'],
      followedAt: json['followed_at'],
      postCount: json['post_count'],
      mutualFollowers: json['mutual_followers'],
      isFollowingBack: json['is_following_back'],
    );
  }
}

class UserPost {
  final String? id;
  final String? title;
  final String? content;
  final String? type;
  final String? imageUrl;
  final String? createdAt;
  final String? stressorName;
  final String? stressorIcon;
  final String? stressorColor;
  final int? likesCount;
  final int? commentsCount;
  final String? createdAtFormatted;
  final List<dynamic>? recentComments;
  final bool? isLiked;

  UserPost({
    this.id,
    this.title,
    this.content,
    this.type,
    this.imageUrl,
    this.createdAt,
    this.stressorName,
    this.stressorIcon,
    this.stressorColor,
    this.likesCount,
    this.commentsCount,
    this.createdAtFormatted,
    this.recentComments,
    this.isLiked,
  });

  factory UserPost.fromJson(Map<String, dynamic> json) {
    return UserPost(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      type: json['type'],
      imageUrl: json['image_url'],
      createdAt: json['created_at'],
      stressorName: json['stressor_name'],
      stressorIcon: json['stressor_icon'],
      stressorColor: json['stressor_color'],
      likesCount: json['likes_count'],
      commentsCount: json['comments_count'],
      createdAtFormatted: json['created_at_formatted'],
      recentComments: json['recent_comments'] ?? [],
      isLiked: json['is_liked'],
    );
  }
}

//////////////////////////////////////

class FollowResponse1 {
  final int status;
  final String message;
  final FollowData? data;

  FollowResponse1({
    required this.status,
    required this.message,
    this.data,
  });

  factory FollowResponse1.fromJson(Map<String, dynamic> json) {
    return FollowResponse1(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null ? FollowData.fromJson(json['data']) : null,
    );
  }
}

class FollowData {
  final String followId;

  FollowData({required this.followId});

  factory FollowData.fromJson(Map<String, dynamic> json) {
    return FollowData(
      followId: json['followId'] ?? '',
    );
  }
}



