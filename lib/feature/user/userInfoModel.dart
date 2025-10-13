class UserInfoModel {
  final String? id;
  final String? username;
  final String? avatar;
  final String? email;
  final String? location;
  final String? role;

  UserInfoModel({
    this.id,
    this.username,
    this.avatar,
    this.email,
    this.location,
    this.role,
  });

  factory UserInfoModel.fromJson(Map<String, dynamic> json) {
    return UserInfoModel(
      id: json['id']?.toString(),
      username: json['username']?.toString(),
      avatar: json['avatar']?.toString(),
      email: json['email']?.toString(),
      location: json['location']?.toString(),
      role: json['role']?.toString(),
    );
  }
}