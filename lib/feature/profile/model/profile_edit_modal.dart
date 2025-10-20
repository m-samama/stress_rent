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
  final String? latestpost;

  final String? bio;

  UpdateProfileData({
    this.avatar,
    this.username,
    this.latestpost,
    this.bio,
  });

  factory UpdateProfileData.fromJson(Map<String, dynamic> json) {
    return UpdateProfileData(
      avatar: json['avatar'],
      username: json['username'],
      latestpost: json['latest_post'],
      bio: json['bio'],
    );
  }
}


////////////////////upload Profile/////////////////////////////////////

class UploadAvatarResponse {
  final int? status;
  final String? message;
  final AvatarData? data;

  UploadAvatarResponse({this.status, this.message, this.data});

  factory UploadAvatarResponse.fromJson(Map<String, dynamic> json) {
    return UploadAvatarResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? AvatarData.fromJson(json['data']) : null,
    );
  }
}

class AvatarData {
  final String? avatarUrl;

  AvatarData({this.avatarUrl});

  factory AvatarData.fromJson(Map<String, dynamic> json) {
    return AvatarData(avatarUrl: json['avatar_url']);
  }
}
