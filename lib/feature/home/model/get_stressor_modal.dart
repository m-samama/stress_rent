class StressorIconsResponse {
  final int status;
  final String message;
  final List<StressorIcons> data;

  StressorIconsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory StressorIconsResponse.fromJson(Map<String, dynamic> json) {
    return StressorIconsResponse(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List<dynamic>)
          .map((e) => StressorIcons.fromJson(e))
          .toList(),
    );
  }
}

class StressorIcons {
  final String id;
  final String name;
  final String iconUrl;
  final String category;
  final String createdAt;

  StressorIcons({
    required this.id,
    required this.name,
    required this.iconUrl,
    required this.category,
    required this.createdAt,
  });

  factory StressorIcons.fromJson(Map<String, dynamic> json) {
    return StressorIcons(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      iconUrl: json['icon_url'] ?? "",
      category: json['category'] ?? "",
      createdAt: json['created_at'] ?? "",
    );
  }
}
