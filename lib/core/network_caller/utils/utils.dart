class Utils {
  static const String baseUrl =
      "https://stressrantapi.zillowdigital.com/api/v1";

  // Auth Endpoints
  static const String singUp = '/auth/register';
  static const String login = '/auth/login';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyResetOtp = '/auth/verify-reset-otp';
  static const String resetPassword = '/auth/reset-password';



  static const String logout = '/auth/logout';

  static const String verifyOTP = '/auth/verify-otp/';
  static const String sendOtp = '/auth/send-otp';

  static const String updateprofile = '/auth/profile';
  // upload profile photo
  static const String updateprofilepicture = '/auth/upload-avatar';
  // upload cover photo
  static const String uploadCoverImage = '/auth/upload-cover';

  static const String getAlljoy = '/user-interests?type=JOY';
  static const String getAllstressors = '/user-interests?type=STRESSOR';
  static const String postStressAndJoy = '/user-interests';

  // User Endpoints
  static const String getAllUsers = '/users';

  // Stressor Endpoints
  static const String getAllStressorIcon = '/stressor/dropdown';
// profile stress
  static const String getAllStressor = '/stress-levels/';
//explore fetch
  static const String fetchCategories = '/stressor';

  static String fetchSingleStressor(String id) => '/post?stressorId=$id';

// commments reply like dislike get
  static String fetchpostcomments(String id) => '/post/$id';
  static String postlike = '/post/like';

  // Post Endpoints
  static const String fetchPosts = '/post';
  static const String postStress = '/post/create';

  static const String comments = '/comments/create';

  // Profile Endpoints
  static const String fetchProfile = '/profile/my-profile/';
  //User profile get
  static String userprofile(String userId) => '/users/profile?userId=$userId';

  // static const String userprofile = '/users/profile?userId=$userId';

  // Follow Endpoints
  static String follow(String id) => '/follow/create/$id';

  static const String follower = '/follow/follower';
  static const String following = '/follow/following';
  static String unfollow(String id) => '/follow/$id';

  // Chat Endpoints
  static const String conversationList = '/chat/conversation-list';
  static const String chatSingleMessage = '/chat/get-single-message';

  // Post Report
  static const String postReport = '/reports/report-user';
  // Post Block
  static const String postBlock = '/blocks/block-user';
//search
  static const String getSearch = '/search?q=';
  static const String getexploreSearch = '/stressor/search?q=';


//trending
  static const String mostCommentedPostsEndpoint = '/post/trending';
}
