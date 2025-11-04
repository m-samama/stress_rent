import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/feature/profile/controller/change_profile_controller.dart';
import 'package:stress_rant/feature/profile/controller/fetch_profile_controller.dart';
import 'package:stress_rant/feature/profile/model/joy_and_stresser_modal.dart';
import 'package:stress_rant/feature/profile/screens/profile_screen.dart';

class JoySelectionController extends GetxController {
  var allInterests = <JoyInterest>[].obs;
  var selected = <String>[].obs;
  var isLoading = false.obs;

  final prefs = SharedPreferencesHelper();

  @override
  void onInit() {
    super.onInit();
    fetchJoyInterests();
  }

  Future<void> fetchJoyInterests() async {
    await prefs.init();
    try {
      isLoading(true);
      final token = prefs.getString('userToken');
      final response = await http.get(
        Uri.parse(Utils.baseUrl + Utils.getAlljoy),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final data = JoyInterestsResponse.fromJson(json);

        allInterests.value =
            data.data.allInterests.where((e) => e.type == "JOY").toList();
      } else {
        Get.snackbar("Error", "Failed to fetch interests");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  void toggle(String name) {
    if (selected.contains(name)) {
      selected.remove(name);
    } else {
      selected.add(name);
    }
  }

  Future<void> saveSelected() async {
    await prefs.init();
    try {
      final token = prefs.getString('userToken');
      final url = Uri.parse(Utils.baseUrl + Utils.postStressAndJoy);

      final selectedIds = allInterests
          .where((e) => selected.contains(e.name))
          .map((e) => e.id)
          .toList();

      final body = jsonEncode({"interest_ids": selectedIds, "type": "JOY"});

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: body,
      );

      print("Response code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        Get.snackbar("Success", "Interests saved successfully!");
        final fetchProfile = Get.find<FetchProfileController>();
        await fetchProfile.fetchProfileDetails(); // refresh
        // Get.offAll(() => ProfileScreen());
        Get.back();
        final profileController = Get.find<ChangeProfileController>();
        profileController.updateIndex(0);
      } else {
        Get.snackbar("Error", "Failed to save interests");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}

class StressorsSelectionController extends GetxController {
  var allInterests = <JoyInterest>[].obs;
  var selected = <String>[].obs;
  var isLoading = false.obs;

  final prefs = SharedPreferencesHelper();

  @override
  void onInit() {
    super.onInit();
    fetchStressors();
  }

  Future<void> fetchStressors() async {
    await prefs.init();
    try {
      isLoading(true);
      final token = prefs.getString('userToken');
      final response = await http.get(
        Uri.parse(Utils.baseUrl + Utils.getAllstressors),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final data = JoyInterestsResponse.fromJson(json);

        // ✅ Filter only STRESSOR type
        allInterests.value =
            data.data.allInterests.where((e) => e.type == "STRESSOR").toList();
      } else {
        Get.snackbar("Error", "Failed to fetch stressors");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  void toggle(String name) {
    if (selected.contains(name)) {
      selected.remove(name);
    } else {
      selected.add(name);
    }
  }

  Future<void> saveSelected() async {
    await prefs.init();
    try {
      final token = prefs.getString('userToken');
      final url = Uri.parse(Utils.baseUrl + Utils.postStressAndJoy);

      final selectedIds = allInterests
          .where((e) => selected.contains(e.name))
          .map((e) => e.id)
          .toList();

      final body =
          jsonEncode({"interest_ids": selectedIds, "type": "STRESSOR"});

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: body,
      );

      print("Response code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        Get.snackbar("Success", "Interests saved successfully!");
        final fetchProfile = Get.find<FetchProfileController>();
        await fetchProfile.fetchProfileDetails(); // refresh
        // Get.offAll(() => ProfileScreen());
        Get.back();
        final profileController = Get.find<ChangeProfileController>();
        profileController.updateIndex(0);
      } else {
        Get.snackbar("Error", "Failed to save interests");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
