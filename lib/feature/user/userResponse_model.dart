import 'package:stress_rant/feature/user/userInfoModel.dart';

class UsersResponse {
 final bool? success;
  final String? message;
  final UserResult? result;

  UsersResponse({this.success, this.message, this.result});

  factory UsersResponse.fromJson(Map<String, dynamic> json) {
    return UsersResponse(
      success: json['success'],
      message: json['message'],
      result: json['result'] != null ? UserResult.fromJson(json['result']) : null,
    );
  }
}

class UserResult {
  Meta2? meta;
  List<UserInfoModel>? userInfo;

  UserResult({this.meta, this.userInfo});

  factory UserResult.fromJson(Map<String, dynamic> json) {
    return UserResult(
      meta: json['meta'] != null ? Meta2.fromJson(json['meta']) : null,
      userInfo: json['userInfo'] != null
          ? List<UserInfoModel>.from(
          json['userInfo'].map((x) => UserInfoModel.fromJson(x)))
          : [],
    );
  }
}

class Meta2 {
  int? total;
  int? page;
  int? limit;
  int? totalPages;

  Meta2({this.total, this.page, this.limit, this.totalPages});

  factory Meta2.fromJson(Map<String, dynamic> json) {
    return Meta2(
      total: json['total'],
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
    );
  }
}
