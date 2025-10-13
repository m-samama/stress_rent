// import 'package:get/get.dart';
// import 'package:logger/logger.dart';  // << import logger
// import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
// import 'package:stress_rant/core/network_caller/service/service.dart';
// import 'package:stress_rant/core/network_caller/utils/utils.dart';
// import 'package:stress_rant/feature/follower/model/follower_model.dart';
//
// class GetFollowerController extends GetxController {
//   var isLoading = false.obs;
//   var followers = <Follower>[].obs;
//   var followings = <Follower>[].obs;
//
//   final Logger _logger = Logger(
//     printer: PrettyPrinter(
//       methodCount: 2, // number of method calls to be displayed
//       errorMethodCount: 5,
//       lineLength: 80,
//       colors: true,
//       printEmojis: true,
//       printTime: true,
//     ),
//   );
//
//   Future<void> fetchFollowers() async {
//     isLoading.value = true;
//     final token = await SharedPreferencesHelper().getString('userToken');
//     final url = "${Utils.baseUrl}${Utils.follower}";
//
//     _logger.i('Fetching Followers - URL: $url');
//     _logger.i('Token: $token');
//
//     final response = await NetworkCaller().getRequest(url, token: token);
//     _logger.d('Followers Raw Response: ${response.responseData}');
//
//     if (response.isSuccess &&
//         response.responseData['result'] != null &&
//         response.responseData['result']['follow'] != null) {
//       final List data = response.responseData['result']['follow'];
//       followers.value = data.map((e) => Follower.fromJson(e['follower'])).toList();
//       _logger.i('Followers fetched: ${followers.length}');
//     } else {
//       followers.clear();
//       _logger.w('Failed to fetch followers or no data found.');
//     }
//
//     isLoading.value = false;
//   }
//
//   Future<void> fetchFollowings() async {
//     isLoading.value = true;
//     final token = await SharedPreferencesHelper().getString('userToken');
//     final url = "${Utils.baseUrl}/follow/following";
//
//     _logger.i('Fetching Followings - URL: $url');
//     _logger.i('Token: $token');
//
//     final response = await NetworkCaller().getRequest(url, token: token);
//     _logger.d('Followings Raw Response: ${response.responseData}');
//
//     if (response.isSuccess &&
//         response.responseData['result'] != null &&
//         response.responseData['result']['follow'] != null) {
//       final List data = response.responseData['result']['follow'];
//       followings.value = data.map((e) => Follower.fromJson(e['following'])).toList();
//       _logger.i('Followings fetched: ${followings.length}');
//     } else {
//       followings.clear();
//       _logger.w('Failed to fetch followings or no data found.');
//     }
//
//     isLoading.value = false;
//   }
// }
