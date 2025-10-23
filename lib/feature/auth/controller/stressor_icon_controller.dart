import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/feature/auth/model/stressor_model.dart';
import 'package:stress_rant/feature/home/model/get_stressor_modal.dart';
import '../../../../core/network_caller/service/service.dart';
import '../../../../core/network_caller/utils/utils.dart';

class StressorIconControllerdrop extends GetxController {
  var stressorList = <StressorIcons>[].obs;
  var selectedStressorId = "".obs;
  var isLoading = false.obs;

  Future<void> fetchStressorIcons() async {
    isLoading.value = true;
    try {
      String url = Utils.baseUrl + Utils.getAllStressorIcon;
      final response = await NetworkCaller().getRequest(url);

    if (response.responseData != null && response.statusCode == 200) {
  final data = StressorIconsResponse.fromJson(response.responseData);
  stressorList.assignAll(data.data); // ab 'data' milega
}
 else {
        Get.snackbar("Error", "Failed to fetch stressor icons");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchStressorIcons();
  }
}


class StressorIconController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();
  Rx<StressorResult?> profileResponse = Rx<StressorResult?>(null);
  RxList<String> stressorIconList = <String>[].obs;
  var isIconAvailable = false.obs;

  Future<void> fetchStressorIcons() async {
    await preferencesHelper.init();

    try {
      isIconAvailable.value = true;

      String url = Utils.baseUrl + Utils.getAllStressorIcon;
      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      var responseData = response.responseData;

      logger.i(responseData);

      if (responseData is Map<String, dynamic>) {
        profileResponse.value = StressorResult.fromJson(responseData);

        logger.i(profileResponse.value?.stressorIcons.isEmpty);

        if (profileResponse.value != null) {
          stressorIconList.assignAll(
              profileResponse.value!.stressorIcons.map((icon) => icon.stressorUrl)
          );
        }

      } else {
        // Get.snackbar("Error", "Unexpected response format");
           logger.e("Error:" "Unexpected response format");
      }
    } catch (e) {
      logger.e("Exception: $e");
      // Get.snackbar("Error", "An unexpected error occurred.");
         logger.e("Error:" "An unexpected error occurred.");
      
    } finally {
      isIconAvailable.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchStressorIcons();
  }
}