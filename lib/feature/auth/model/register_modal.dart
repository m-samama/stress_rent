class Register {
  final String? id;
  final String? username;
  final String? email;
  final String? phoneNo;
  final String? avatar;
  final String? dob;
  final String? location;
  final String? bio;
  final String? role;
  final String? status;
  final String? createdAt;
  final String? token;

  Register({
    required this.id,
    required this.username,
    required this.email,
    this.phoneNo,
    this.avatar,
    this.dob,
    this.location,
    this.bio,
    required this.role,
    required this.status,
    required this.createdAt,
    required this.token,
  });

  factory Register.fromJson(Map<String, dynamic> json) {
    return Register(
      id: json['data']['user']['id'],
      username: json['data']['user']['username'],
      email: json['data']['user']['email'],
      phoneNo: json['data']['user']['phoneNo'],
      avatar: json['data']['user']['avatar'],
      dob: json['data']['user']['dob'],
      location: json['data']['user']['location'],
      bio: json['data']['user']['bio'],
      role: json['data']['user']['role'],
      status: json['data']['user']['status'],
      createdAt: json['data']['user']['created_at'],
      token: json['data']['token'],
    );
  }
}

// ---- send otp

class SendOtpResponse {
  final int status;
  final String message;
  final String otp;

  SendOtpResponse({
    required this.status,
    required this.message,
    required this.otp,
  });

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendOtpResponse(
      status: json['status'],
      message: json['message'],
      otp: json['data']['otp'],
    );
  }
}

// -----verify otpp


class VerifyOtpResponse {
  final int status;
  final String message;
  final String token;
  final User user;

  VerifyOtpResponse({
    required this.status,
    required this.message,
    required this.token,
    required this.user,
  });

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) {
    return VerifyOtpResponse(
      status: json['status'],
      message: json['message'],
      token: json['data']['token'],
      user: User.fromJson(json['data']['user']),
    );
  }
}

class User {
  final String id;
  final String username;
  final String email;

  User({
    required this.id,
    required this.username,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'].toString(),
      username: json['username'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

// class VerifyOtpResponse {
//   final int status;
//   final String message;
//   final String token;
//   final User user;

//   VerifyOtpResponse({
//     required this.status,
//     required this.message,
//     required this.token,
//     required this.user,
//   });

//   factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) {
//     return VerifyOtpResponse(
//       status: json['status'],
//       message: json['message'],
//       token: json['data']['token'],
//       user: User.fromJson(json['data']['user']),
//     );
//   }
// }

// class User {
//   final String id;
//   final String username;
//   final String email;

//   User({
//     required this.id,
//     required this.username,
//     required this.email,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'],
//       username: json['username'],
//       email: json['email'],
//     );
//   }
// }
