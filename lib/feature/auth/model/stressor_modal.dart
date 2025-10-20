class StressLevelResponse {
  final int status;
  final String message;
  final List<StressLevel> levels;

  StressLevelResponse({
    required this.status,
    required this.message,
    required this.levels,
  });

  factory StressLevelResponse.fromJson(Map<String, dynamic> json) {
    return StressLevelResponse(
      status: json['status'],
      message: json['message'],
      levels: (json['data']['levels'] as List)
          .map((e) => StressLevel.fromJson(e))
          .toList(),
    );
  }
}

class StressLevel {
  final int levelNumber;
  final String emoji;
  final String description;
  final String color;

  StressLevel({
    required this.levelNumber,
    required this.emoji,
    required this.description,
    required this.color,
  });

  factory StressLevel.fromJson(Map<String, dynamic> json) {
    return StressLevel(
      levelNumber: json['level_number'],
      emoji: json['emoji'],
      description: json['description'],
      color: json['color'],
    );
  }
}


//////////////////////////////

class StressLevelUpdateResponse {
  final int status;
  final String message;
  final StressLevelData data;

  StressLevelUpdateResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory StressLevelUpdateResponse.fromJson(Map<String, dynamic> json) {
    return StressLevelUpdateResponse(
      status: json['status'],
      message: json['message'],
      data: StressLevelData.fromJson(json['data']),
    );
  }
}

class StressLevelData {
  final int levelNumber;
  final String notes;
  final bool isPublic;
  final String updatedAt;
  final String emoji;
  final String description;
  final String color;

  StressLevelData({
    required this.levelNumber,
    required this.notes,
    required this.isPublic,
    required this.updatedAt,
    required this.emoji,
    required this.description,
    required this.color,
  });

  factory StressLevelData.fromJson(Map<String, dynamic> json) {
    return StressLevelData(
      levelNumber: json['level_number'] ?? 0,
      notes: json['notes'] ?? '',
      isPublic: json['is_public'] == 1 || json['is_public'] == true,
      updatedAt: json['updated_at'] ?? '',
      emoji: json['emoji'] ?? '',
      description: json['description'] ?? '',
      color: json['color'] ?? '',
    );
  }
}
