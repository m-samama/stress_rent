import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:stress_rant/feature/auth/model/stressor_modal.dart';

import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/feature/profile/controller/fetch_profile_controller.dart';

//---------------------------------------------
// GET Response Modal (already exists)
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
  final int? levelNumber;
  final String? emoji;
  final String? description;
  final String? color;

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

//---------------------------------------------
// CONTROLLER
class StressLevelController extends GetxController {
  var stressLevels = <StressLevel>[].obs;
  var selectedIndex = 0.obs;
  var isLoading = false.obs;
  var isUpdating = false.obs;

  final prefs = SharedPreferencesHelper();

  @override
  void onInit() {
    super.onInit();
    fetchStressLevels();
  }

  /// ✅ Fetch all stress levels (GET)
  Future<void> fetchStressLevels() async {
    final url = Uri.parse('${Utils.baseUrl}/stress-levels/');
    try {
      isLoading(true);
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final parsed = StressLevelResponse.fromJson(data);
        stressLevels.assignAll(parsed.levels);
      } else {
        Get.snackbar('Error', 'Failed to fetch stress levels');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  /// 🟢 When user taps a bar (selects stress level)
  void selectBar(int index) async {
    selectedIndex.value = index;

    final selectedLevel = stressLevels[index].levelNumber;

    // 🔄 Update to backend
    await updateStressLevel(
      level: selectedLevel??0,
      notes: "Feeling ${stressLevels[index].description}",
      isPublic: false,
    );
  }

  /// ✅ Update Stress Level (POST)
  Future<void> updateStressLevel({
    required int level,
    required String notes,
    required bool isPublic,
  }) async {
    await prefs.init();
    final token = prefs.getString('userToken');
    final url = Uri.parse('${Utils.baseUrl}/stress-levels/');

    try {
      isUpdating(true);

      final body = jsonEncode({
        "stress_level": level,
        "notes": notes,
        "is_public": isPublic,
      });

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: body,
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final parsed = StressLevelUpdateResponse.fromJson(data);

        Get.snackbar(
          "✅ Success",
          "Stress level updated: ${parsed.data.description}",
        );

        // 🔁 Refresh stress level list
        await fetchStressLevels();

        // 🔄 Refresh profile (so emoji & color update in ProfileScreen)
        if (Get.isRegistered<FetchProfileController>()) {
          final fetchProfile = Get.find<FetchProfileController>();
          await fetchProfile.fetchProfileDetails();
        }
      } else {
        Get.snackbar("Error", "Failed to update stress level");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isUpdating(false);
    }
  }
}


// class StressLevelController extends GetxController {
//   var stressLevels = <StressLevel>[].obs;
//   var selectedIndex = 0.obs;
//   var isLoading = false.obs;

//   Future<void> fetchStressLevels() async {
//     const url = 'https://stressrantapi.zillowdigital.com/api/v1/stress-levels/';
//     try {
//       isLoading(true);
//       final response = await http.get(Uri.parse(url));

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         final parsed = StressLevelResponse.fromJson(data);
//         stressLevels.assignAll(parsed.levels);
//       } else {
//         Get.snackbar('Error', 'Failed to fetch stress levels');
//       }
//     } catch (e) {
//       Get.snackbar('Error', e.toString());
//     } finally {
//       isLoading(false);
//     }
//   }

//   void selectBar(int index) {
//     selectedIndex.value = index;
//   }

//   @override
//   void onInit() {
//     super.onInit();
//     fetchStressLevels();
//   }
// }

