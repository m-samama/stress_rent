class UserProfileResponse {
  final bool success;
  final String message;
  final UserProfile result;

  UserProfileResponse({
    required this.success,
    required this.message,
    required this.result,
  });

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) {
    return UserProfileResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      result: UserProfile.fromJson(json['result'] ?? {}),
    );
  }
}

class UserProfile {
  final String id;
  final String username;
  final String? avatar;
  final String? coverPhoto;
  final String bio;
  final String iconStyle;
  final String stressorId;
  final List<UserInterest> userInterests;

  UserProfile({
    required this.id,
    required this.username,
    this.avatar,
    this.coverPhoto,
    required this.bio,
    required this.iconStyle,
    required this.stressorId,
    required this.userInterests,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      avatar: json['avatar']?.toString(),
      coverPhoto: json['coverPhoto']?.toString(),
      bio: json['bio']?.toString() ?? '',
      iconStyle: json['iconStyle']?.toString() ?? '',
      stressorId: json['stressorId']?.toString() ?? '',
      userInterests: (json['userInterests'] as List<dynamic>? ?? [])
          .map((x) => UserInterest.fromJson(x))
          .toList(),
    );
  }

  get stat => null;
}

class UserInterest {
  final String id;
  final String title;

  UserInterest({
    required this.id,
    required this.title,
  });

  factory UserInterest.fromJson(Map<String, dynamic> json) {
    return UserInterest(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
    );
  }
}