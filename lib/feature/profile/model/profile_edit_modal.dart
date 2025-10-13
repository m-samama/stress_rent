class UpdateProfileResponse {
  final int status;
  final String message;
  final UpdateProfileData? data;

  UpdateProfileResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory UpdateProfileResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProfileResponse(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? UpdateProfileData.fromJson(json['data'])
          : null,
    );
  }
}

class UpdateProfileData {
  final String? avatar;
  final String? username;
  final String? bio;

  UpdateProfileData({
    this.avatar,
    this.username,
    this.bio,
  });

  factory UpdateProfileData.fromJson(Map<String, dynamic> json) {
    return UpdateProfileData(
      avatar: json['avatar'],
      username: json['username'],
      bio: json['bio'],
    );
  }
}
