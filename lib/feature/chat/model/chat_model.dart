class Message {
  final String id;
  final String senderId;
  final String receiverId;
  final String content;
  final String conversationId;
  final bool read;
  final DateTime createdAt;
  final DateTime updatedAt;

  Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.conversationId,
    required this.read,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] ?? '',
      senderId: json['senderId'] ?? '',
      receiverId: json['receiverId'] ?? '',
      content: json['content'] ?? '',
      conversationId: json['conversationId'] ?? '',
      read: json['read'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'conversationId': conversationId,
      'read': read,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

/////////////////////////////////
class Conversation {
  final String id;
  final String? lastMessage;
  final String updatedAt;
  final String otherUserId;
  final String otherUserUsername;
  final String? otherUserAvatar;
  final String? otherUserBio;
  final int unreadCount;

  Conversation({
    required this.id,
    this.lastMessage,
    required this.updatedAt,
    required this.otherUserId,
    required this.otherUserUsername,
    this.otherUserAvatar,
    this.otherUserBio,
    required this.unreadCount,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'] ?? '',
      lastMessage: json['lastMessage'],
      updatedAt: json['updated_at'] ?? '',
      otherUserId: json['other_user_id'] ?? '',
      otherUserUsername: json['other_user_username'] ?? '',
      otherUserAvatar: json['other_user_avatar'],
      otherUserBio: json['other_user_bio'],
      unreadCount: json['unread_count'] ?? 0,
    );
  }
}
