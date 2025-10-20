class JoyInterestsResponse {
  final int status;
  final String message;
  final JoyData data;

  JoyInterestsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory JoyInterestsResponse.fromJson(Map<String, dynamic> json) {
    return JoyInterestsResponse(
      status: json['status'],
      message: json['message'],
      data: JoyData.fromJson(json['data']),
    );
  }
}

class JoyData {
  final List<JoyInterest> allInterests;

  JoyData({required this.allInterests});

  factory JoyData.fromJson(Map<String, dynamic> json) {
    return JoyData(
      allInterests: (json['all_interests'] as List)
          .map((e) => JoyInterest.fromJson(e))
          .toList(),
    );
  }
}

class JoyInterest {
  final int id;
  final String name;
  final String type;
  final String icon;
  final String color;

  JoyInterest({
    required this.id,
    required this.name,
    required this.type,
    required this.icon,
    required this.color,
  });

  factory JoyInterest.fromJson(Map<String, dynamic> json) {
    return JoyInterest(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      icon: json['icon'] ?? '',
      color: json['color'] ?? '#FFFFFF',
    );
  }
}


//////////////////////////

class SaveInterestsResponse {
  final int? status;
  final String? message;
  final SaveInterestsData? data;

  SaveInterestsResponse({
    this.status,
    this.message,
    this.data,
  });

  factory SaveInterestsResponse.fromJson(Map<String, dynamic> json) {
    return SaveInterestsResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null
          ? SaveInterestsData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class SaveInterestsData {
  final int? savedCount;
  final UserInterests? userInterests;

  SaveInterestsData({
    this.savedCount,
    this.userInterests,
  });

  factory SaveInterestsData.fromJson(Map<String, dynamic> json) {
    return SaveInterestsData(
      savedCount: json['saved_count'],
      userInterests: json['user_interests'] != null
          ? UserInterests.fromJson(json['user_interests'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "saved_count": savedCount,
        "user_interests": userInterests?.toJson(),
      };
}

class UserInterests {
  final List<InterestItem>? stressors;
  final List<InterestItem>? joy;

  UserInterests({
    this.stressors,
    this.joy,
  });

  factory UserInterests.fromJson(Map<String, dynamic> json) {
    return UserInterests(
      stressors: json['STRESSOR'] != null
          ? List<InterestItem>.from(
              json['STRESSOR'].map((x) => InterestItem.fromJson(x)))
          : [],
      joy: json['JOY'] != null
          ? List<InterestItem>.from(
              json['JOY'].map((x) => InterestItem.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        "STRESSOR": stressors?.map((x) => x.toJson()).toList(),
        "JOY": joy?.map((x) => x.toJson()).toList(),
      };
}

class InterestItem {
  final int? id;
  final String? name;
  final String? type;
  final String? icon;
  final String? color;
  final String? selectedAt;

  InterestItem({
    this.id,
    this.name,
    this.type,
    this.icon,
    this.color,
    this.selectedAt,
  });

  factory InterestItem.fromJson(Map<String, dynamic> json) {
    return InterestItem(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      icon: json['icon'],
      color: json['color'],
      selectedAt: json['selected_at'],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "type": type,
        "icon": icon,
        "color": color,
        "selected_at": selectedAt,
      };
}
