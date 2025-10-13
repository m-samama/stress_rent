class LoginResponse {
  final int status;
  final String message;
  final User user;
  final String token;

  LoginResponse({
    required this.status,
    required this.message,
    required this.user,
    required this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json["status"],
      message: json["message"],
      user: User.fromJson(json["data"]["user"]),
      token: json["data"]["token"],
    );
  }
}

class User {
  final String id;
  final String username;
  final String email;
  final String? avatar;
  final String phoneNo;
  final String dob;
  final String location;
  final String? bio;
  final String role;
  final String status;
  final String createdAt;

  User({
    required this.id,
    required this.username,
    required this.email,
    this.avatar,
    required this.phoneNo,
    required this.dob,
    required this.location,
    this.bio,
    required this.role,
    required this.status,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      username: json["username"],
      email: json["email"],
      avatar: json["avatar"],
      phoneNo: json["phoneNo"],
      dob: json["dob"],
      location: json["location"],
      bio: json["bio"],
      role: json["role"],
      status: json["status"],
      createdAt: json["created_at"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "username": username,
      "email": email,
      "avatar": avatar,
      "phoneNo": phoneNo,
      "dob": dob,
      "location": location,
      "bio": bio,
      "role": role,
      "status": status,
      "created_at": createdAt,
    };
  }
}
