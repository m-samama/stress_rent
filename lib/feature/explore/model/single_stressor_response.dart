// class StressorResponse {
//   final bool success;
//   final String message;
//   final StressorResult result;

//   StressorResponse({
//     required this.success,
//     required this.message,
//     required this.result,
//   });

//   factory StressorResponse.fromJson(Map<String, dynamic> json) {
//     return StressorResponse(
//       success: json['success'],
//       message: json['message'],
//       result: StressorResult.fromJson(json['result']),
//     );
//   }
// }

// class StressorResult {
//   final Stressor stressor;

//   StressorResult({
//     required this.stressor,
//   });

//   factory StressorResult.fromJson(Map<String, dynamic> json) {
//     return StressorResult(
//       stressor: Stressor.fromJson(json['stressor']),
//     );
//   }
// }

// class Stressor {
//   final String id;
//   final List<Post> post;

//   Stressor({
//     required this.id,
//     required this.post,
//   });

//   factory Stressor.fromJson(Map<String, dynamic> json) {
//     return Stressor(
//       id: json['id'],
//       post: List<Post>.from(json['Post'].map((x) => Post.fromJson(x))),
//     );
//   }
// }

// class Post {
//   final String id;
//   final String title;
//   final String description;
//   final String iconStyle;
//   final DateTime createdAt;
//   final User user;
//   final List<Comment> comment;

//   Post({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.iconStyle,
//     required this.createdAt,
//     required this.user,
//     required this.comment,
//   });

//   factory Post.fromJson(Map<String, dynamic> json) {
//     return Post(
//       id: json['id'],
//       title: json['title'],
//       description: json['description'],
//       iconStyle: json['iconStyle'],
//       createdAt: DateTime.parse(json['createdAt']),
//       user: User.fromJson(json['user']),
//       comment: List<Comment>.from(json['comment'].map((x) => Comment.fromJson(x))),
//     );
//   }
// }

// class User {
//   final String id;
//   final String username;

//   User({
//     required this.id,
//     required this.username,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'],
//       username: json['username'],
//     );
//   }
// }

// class Comment {
//   // You can add fields as per your actual comment structure later
//   Comment();

//   factory Comment.fromJson(Map<String, dynamic> json) {
//     return Comment();
//   }
// }
