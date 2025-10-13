class StressorIconResponse {
  final bool success;
  final String message;
  final StressorResult? result;

  StressorIconResponse({
    required this.success,
    required this.message,
    required this.result,
  });

  factory StressorIconResponse.fromJson(Map<String, dynamic> json) {
    return StressorIconResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      result: json['result'] != null
          ? StressorResult.fromJson(json['result'])
          : null,
    );
  }
}

class StressorResult {
  final Meta? meta;
  final List<StressorIcon> stressorIcons;

  StressorResult({
    required this.meta,
    required this.stressorIcons,
  });

  factory StressorResult.fromJson(Map<String, dynamic> json) {
    return StressorResult(
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
      stressorIcons: (json['stressorIcon'] as List?)?.map((x) => StressorIcon.fromJson(x)).toList() ?? [],
    );
  }
}

class Meta {
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  Meta({
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      total: json['total'] ?? 0,
      page: json['page'] ?? 0,
      limit: json['limit'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
    );
  }
}

class StressorIcon {
  final String id;
  final String stressorUrl;
  final String iconName;
  final DateTime createdAt;
  final DateTime updatedAt;

  StressorIcon({
    required this.id,
    required this.stressorUrl,
    required this.iconName,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StressorIcon.fromJson(Map<String, dynamic> json) {
    return StressorIcon(
      id: json['id'] ?? '',
      stressorUrl: json['stressorUrl'] ?? '',
      iconName: json['iconName'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'stressorUrl': stressorUrl,
      'iconName': iconName,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
