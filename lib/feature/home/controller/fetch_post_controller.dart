
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:stress_rant/feature/home/model/fetch_posts_modal.dart';
import '../../../../core/helper/sheared_prefarences_helper.dart';
import '../../../../core/network_caller/service/service.dart';
import '../../../../core/network_caller/utils/utils.dart';

// class FetchPostController extends GetxController {
//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final Logger logger = Logger();

//   var isProfileDetailsAvailable = false.obs;
//   var isLoading = false.obs; // 👈 add kiya

//   Rx<PostResult?> postResponse = Rx<PostResult?>(null);

//   // 👇 shortcut getter for posts
//   List<Post> get posts => postResponse.value?.post ?? [];

//   Future<void> fetchProfileDetails() async {
//     isLoading.value = true; // 👈 start loading
//     postResponse.value = null;
//     await preferencesHelper.init();

//     try {
//       isProfileDetailsAvailable.value = true;

//       String url = Utils.baseUrl + Utils.fetchPosts;
//       final response = await NetworkCaller().getRequest(
//         url,
//         token: preferencesHelper.getString('userToken'),
//       );

//       var responseData = response.responseData;

//       logger.i(responseData);

//       if (responseData is Map<String, dynamic>) {
//         postResponse.value = PostResult.fromJson(responseData);
//         logger.i("${postResponse.value?.post}");
//         debugPrint("✅ First Post Title: ${postResponse.value?.post?.first.title}");
//       } else {
//         Get.snackbar("Error", "Unexpected response format");
//       }
//     } catch (e) {
//       logger.e("Exception: $e");
//       Get.snackbar("Error", "An unexpected error occurred.");
//     } finally {
//       isProfileDetailsAvailable.value = false;
//       isLoading.value = false; // 👈 stop loading
//     }
//   }

//   // 👇 refresh method
//   Future<void> refreshPosts() async {
//     await fetchProfileDetails();
//   }

//   @override
//   void onInit() {
//     super.onInit();
//     fetchProfileDetails();
//   }
// }



class FetchPostController extends GetxController {
  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final Logger logger = Logger();
  var isLoading = false.obs;

  RxList<PostItem> posts = <PostItem>[].obs;

  Future<void> fetchProfileDetails() async {
    posts.clear();
    await preferencesHelper.init();

    try {
      isLoading.value = true;

      String url = Utils.baseUrl + Utils.fetchPosts;
      final response = await NetworkCaller().getRequest(
        url,
        token: preferencesHelper.getString('userToken'),
      );

      var responseData = response.responseData;
      logger.i(responseData);

      if (responseData is Map<String, dynamic>) {
        final postsResponse = PostsResponse.fromJson(responseData);
        posts.assignAll(postsResponse.data);
        debugPrint("✅ First Post Title: ${posts.first.title}");
      } else {
        Get.snackbar("Error", "Unexpected response format");
      }
    } catch (e) {
      logger.e("Exception: $e");
      Get.snackbar("Error", "An unexpected error occurred.");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchProfileDetails();
  }
}



// class FetchPostController extends GetxController {
//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
//   final Logger logger = Logger();
//   var isProfileDetailsAvailable = false.obs;

//   Rx<PostResult?> postResponse = Rx<PostResult?>(null);

//   Future<void> fetchProfileDetails() async {
//     postResponse.value = null;
//     await preferencesHelper.init();
//     try {
//       isProfileDetailsAvailable.value = true;

//       String url = Utils.baseUrl + Utils.fetchPosts;
//       final response = await NetworkCaller().getRequest(
//         url,
//         token: preferencesHelper.getString('userToken'),
//       );

//       var responseData = response.responseData;

//       logger.i(responseData);

//       if (responseData is Map<String, dynamic>) {
//         postResponse.value = PostResult.fromJson(responseData);
//         logger.i("${postResponse.value?.post}");
//         debugPrint("+++++++++++++++++++++++++++++++✅ Club ID: ${postResponse.value?.post?.first.title}");
//       } else {
//         Get.snackbar("Error", "Unexpected response format");
//       }
//     } catch (e) {
//       logger.e("Exception: $e");
//       Get.snackbar("Error", "An unexpected error occurred.");
//     } finally {
//       isProfileDetailsAvailable.value = false;
//     }
//   }


//   @override
//   void onInit() {
//     super.onInit();
//     fetchProfileDetails();
//   }
// }