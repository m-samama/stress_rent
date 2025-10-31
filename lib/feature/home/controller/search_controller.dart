import 'dart:async';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import 'package:stress_rant/feature/home/model/search_modal.dart';

class SearchController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();

  /// Loading state
  var isLoading = false.obs;

  /// Search results lists
  RxList<SearchResult> results = <SearchResult>[].obs;
  Rx<Metadata?> metadata = Rx<Metadata?>(null);

  /// 🔁 Debounce timer for smooth search
  Timer? _debounce;

  /// 🧹 Clear search results
  void clearResults() {
    results.clear();
    metadata.value = null;
  }

  /// 📊 Check if results are empty
  bool get hasNoResults => results.isEmpty && !isLoading.value;

  /// 🌐 Fetch search results from API
  Future<void> fetchSearchResults(String query) async {
    if (query.trim().isEmpty) {
      clearResults();
      return;
    }

    clearResults();
    await preferencesHelper.init();

    try {
      isLoading.value = true;

      // 🔗 Endpoint build karte hain
      final String url = "${Utils.baseUrl}${Utils.getSearch}$query";
      logger.i("🌐 Requesting: $url");

      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      final responseData = response.responseData;
      logger.i(responseData);

      if (responseData is Map<String, dynamic>) {
        final searchResponse = SearchResponse.fromJson(responseData);

        if (searchResponse.data != null &&
            searchResponse.data!.results.isNotEmpty) {
          results.assignAll(searchResponse.data!.results);
          metadata.value = searchResponse.data!.metadata;

          logger.i(
              "✅ Results fetched — Total: ${results.length}, Query: ${metadata.value?.query ?? 'N/A'}");
        } else {
          Get.snackbar("No Results", "No data found for your search.");
        }
      } else {
        // Get.snackbar("Error", "Unexpected response format from server.");
         logger.e("Error:" "Unexpected response format from server.");
      }
    } catch (e, stack) {
      logger.e("❌ Exception: $e", error: e, stackTrace: stack);
      Get.snackbar("Error", "Something went wrong while searching.");
    } finally {
      isLoading.value = false;
    }
  }

  /// 💨 Debounced search call — smooth typing experience
  void onSearchChanged(String query) {
    // purani debounce cancel karo
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    // 500ms ka delay rakho
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.trim().isNotEmpty) {
        fetchSearchResults(query);
      } else {
        clearResults();
      }
    });
  }

  @override
  void onClose() {
    _debounce?.cancel();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
  }
}
