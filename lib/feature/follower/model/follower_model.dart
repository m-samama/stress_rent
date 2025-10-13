class FollowUser {
  final String username;
  final String? avatar;
  final String email;

  FollowUser({required this.username, this.avatar, required this.email});

  factory FollowUser.fromJson(Map<String, dynamic> json) {
    return FollowUser(
      username: json['username'] ?? '',
      avatar: json['avatar'],
      email: json['email'] ?? '',
    );
  }
}

class FollowerModel {
  final String id;
  final String status;
  final FollowUser user;

  FollowerModel({required this.id, required this.status, required this.user});

  factory FollowerModel.fromJson(Map<String, dynamic> json) {
    return FollowerModel(
      id: json['id']??'',
      status: json['status']??'',
      user: FollowUser.fromJson(json['follower']??''),
    );
  }
}

class FollowingModel {
  final String id;
  final String status;
  final FollowUser user;

  FollowingModel({required this.id, required this.status, required this.user});

  factory FollowingModel.fromJson(Map<String, dynamic> json) {
    return FollowingModel(
      id: json['id']??'',
      status: json['status']??'',
      user: FollowUser.fromJson(json['following']??''),
    );
  }
}
