import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stress_rant/core/helper/sheared_prefarences_helper.dart';
import 'package:stress_rant/core/network_caller/service/service.dart';
import 'package:stress_rant/core/network_caller/utils/utils.dart';
import '../../profile/controller/fetch_profile_controller.dart';
import '../../profile/controller/profile_bar_controller.dart';
import '../screens/otp_screen.dart';
import 'date_controller.dart';
import 'gender_dropdown_controller.dart';
import 'location_dropdown_controller.dart';
import 'package:stress_rant/feature/auth/controller/stressor_icon_controller.dart';

class SignUpController extends GetxController {
  var isEyeOpen = false.obs;
  var isLoading = false.obs;

  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final ageController = TextEditingController();

  final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  // Dropdown Controllers
  final LocationDropdownController locationController = Get.put(LocationDropdownController());
  final IconStyleDropdownController genderController = Get.put(IconStyleDropdownController());
  final DateController dateController = Get.put(DateController());
  final StressorIconController iconController = Get.put(StressorIconController());
  final barController = Get.put(BarController());
  final fetchProfile = Get.put(FetchProfileController());

  void updateEye() {
    isEyeOpen.value = !isEyeOpen.value;
  }

  /// 📌 SignUp API
  Future<void> signUp(BuildContext context) async {
    final email = emailController.text.trim();

    // 🧠 Map icon style to API-friendly string
    String iconTheme = "CLASSIC"; // default
    final selected = genderController.selectedGender.value.toUpperCase();

    if (selected.contains("CAT")) {
      iconTheme = "CAT";
    } else if (selected.contains("DOG")) {
      iconTheme = "DOG";
    }

    Map<String, dynamic> registration = {
      "username": usernameController.text.trim(),
      "email": email,
      "password": passwordController.text.trim(),
      "phoneNo": phoneController.text.trim(),
      "dob": ageController.text.trim().isEmpty
          ? "0000-00-00"
          : ageController.text.trim(),
      "location": locationController.selectedLocation.value.isEmpty
          ? "Select"
          : locationController.selectedLocation.value,
      "icon_theme": iconTheme, // ✅ Added this line
    };

    debugPrint("📤 Sending Registration Payload: $registration");

    try {
      isLoading.value = true;
      String url = Utils.baseUrl + Utils.singUp;

      final response = await NetworkCaller().postRequest(url, body: registration);
      debugPrint("📥 API Response: ${response.responseData}");

      if (response.isSuccess) {
        await preferencesHelper.init(); // ✅ ensure SharedPreferences is ready

        // Save email for OTP screen
        await preferencesHelper.setString("userEmail", emailController.text.trim());
        debugPrint("✅ Email saved locally: ${emailController.text.trim()}");

        Get.snackbar(
          "Success",
          "Registration successful. Please check your email for OTP",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // ✅ Navigate to OTP screen
        Get.to(() => OtpScreen());
      } else if (response.statusCode == 409) {
        Get.snackbar(
          "Email Exist",
          "This email already been used",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          "Registration failed",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("❌ Exception during signup: $e");
      Get.snackbar(
        "Error",
        "Something went wrong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    usernameController.dispose();
    phoneController.dispose();
    ageController.dispose();
    super.onClose();
  }
}


// class SignUpController extends GetxController {
//   var isEyeOpen = false.obs;
//   var isLoading = false.obs;

//   final emailController = TextEditingController();
//   final usernameController = TextEditingController();
//   final passwordController = TextEditingController();
//   final phoneController = TextEditingController();
//   final ageController = TextEditingController();

//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

//   // Dropdown Controllers
//   final LocationDropdownController locationController =
//       Get.put(LocationDropdownController());
//   final IconStyleDropdownController genderController =
//       Get.put(IconStyleDropdownController());
//   final DateController dateController = Get.put(DateController());
//   final StressorIconController iconController =
//       Get.put(StressorIconController());
//   final barController = Get.put(BarController());
//   final fetchProfile = Get.put(FetchProfileController());

//   void updateEye() {
//     isEyeOpen.value = !isEyeOpen.value;
//   }

//   /// 📌 SignUp API
//   Future<void> signUp(BuildContext context) async {
//     final email = emailController.text.trim();

//     Map<String, dynamic> registration = {
//       "username": usernameController.text.trim(),
//       "email": email,
//       "password": passwordController.text.trim(),
//       "phoneNo": phoneController.text.trim(),
//       "dob": ageController.text.trim().isEmpty
//           ? "0000-00-00"
//           : ageController.text.trim(),
//       "location": locationController.selectedLocation.value.isEmpty
//           ? "Select"
//           : locationController.selectedLocation.value,
//     };

//     debugPrint("📤 Sending Registration Payload: $registration");

// try {
//   isLoading.value = true;
//   String url = Utils.baseUrl + Utils.singUp;

//   final response = await NetworkCaller().postRequest(url, body: registration);
//   debugPrint("📥 API Response: ${response.responseData}");

//   if (response.isSuccess) {
//     await preferencesHelper.init(); // ✅ ensure SharedPreferences is ready

//     // Save email for OTP screen
//     await preferencesHelper.setString("userEmail", emailController.text.trim());
//     debugPrint("✅ Email saved locally: ${emailController.text.trim()}");

//     // There is no token in response, so skip token save
//     Get.snackbar(
//       "Success",
//       "Registration successful. Please check your email for OTP",
//       backgroundColor: Colors.green,
//       colorText: Colors.white,
//     );

//     // ✅ Navigate to OTP screen
//     Get.to(() => OtpScreen());
//   } else if (response.statusCode == 409) {
//     Get.snackbar(
//       "Email Exist",
//       "This email already been used",
//       backgroundColor: Colors.red,
//       colorText: Colors.white,
//     );
//   } else {
//     Get.snackbar(
//       "Error",
//       "Registration failed",
//       backgroundColor: Colors.red,
//       colorText: Colors.white,
//     );
//   }
// } catch (e) {
//   debugPrint("❌ Exception during signup: $e");
//   Get.snackbar(
//     "Error",
//     "Something went wrong",
//     backgroundColor: Colors.red,
//     colorText: Colors.white,
//   );
// } finally {
//   isLoading.value = false;
// }

//   }

//   @override
//   void onClose() {
//     emailController.dispose();
//     passwordController.dispose();
//     usernameController.dispose();
//     phoneController.dispose();
//     ageController.dispose();
//     super.onClose();
//   }
// }


















// class SignUpController extends GetxController {
//   var isEyeOpen = false.obs;
//   var isLoading = false.obs;

//   final emailController = TextEditingController();
//   final usernameController = TextEditingController();
//   final passwordController = TextEditingController();
//   final phoneController = TextEditingController();
//   final ageController = TextEditingController();

//   final SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

//   // Dropdown Controllers
//   final LocationDropdownController locationController =
//       Get.put(LocationDropdownController());
//   final IconStyleDropdownController genderController =
//       Get.put(IconStyleDropdownController());
//   final DateController dateController = Get.put(DateController());
//   final StressorIconController iconController =
//       Get.put(StressorIconController());
//   final barController = Get.put(BarController());
//   final fetchProfile = Get.put(FetchProfileController());

//   void updateEye() {
//     isEyeOpen.value = !isEyeOpen.value;
//   }

//   /// 📌 SignUp API
//   Future<void> signUp(BuildContext context) async {
//     Map<String, dynamic> registration = {
//       "username": usernameController.text.trim(),
//       "email": emailController.text.trim(),
//       "password": passwordController.text.trim(),
//       "phoneNo": phoneController.text.trim(),
//       "dob": ageController.text.trim().isEmpty
//           ? "0000-00-00"
//           : ageController.text.trim(),
//       "location": locationController.selectedLocation.value.isEmpty
//           ? "Select"
//           : locationController.selectedLocation.value,
//     };

//     // ✅ Debug print request payload
//     debugPrint("📤 Sending Registration Payload: $registration");

//     try {
//       isLoading.value = true;
//       String url = Utils.baseUrl + Utils.singUp;

//       final response =
//           await NetworkCaller().postRequest(url, body: registration);

//       debugPrint("📥 API Response: ${response.responseData}");

//       if (response.isSuccess) {
//         String? token;

//         if (response.responseData['data'] != null) {
//           // Case 1: response has "data"
//           token = response.responseData['data']['token'];
//         } else if (response.responseData['token'] != null) {
//           // Case 2: response has only "token" + "otp"
//           token = response.responseData['token'];
//           debugPrint("📩 OTP received: ${response.responseData['otp']}");
//         }

//         if (token != null) {
//           await preferencesHelper.setString("userToken", token);
//           debugPrint("✅ Token saved: $token");
//         }

//         // Clear fields
//         emailController.clear();
//         passwordController.clear();
//         usernameController.clear();
//         phoneController.clear();
//         ageController.clear();

//         Get.snackbar("Success", "User registered successfully",
//             backgroundColor: Colors.green, colorText: Colors.white);

//         // Always go to OTP screen
//         Get.to(() => OtpScreen());
//       } else if (response.statusCode == 409) {
//         debugPrint("⚠️ Email already exists");
//         Get.snackbar("Email Exist", "This email already been used",
//             backgroundColor: Colors.red, colorText: Colors.white);
//       } else {
//         debugPrint("❌ Registration failed: ${response.responseData}");
//         Get.snackbar("Error", "Registration failed",
//             backgroundColor: Colors.red, colorText: Colors.white);
//       }
//     } catch (e) {
//       debugPrint("❌ Exception during signup: $e");
//       Get.snackbar("Error", "Something went wrong",
//           backgroundColor: Colors.red, colorText: Colors.white);
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   @override
//   void onClose() {
//     emailController.dispose();
//     passwordController.dispose();
//     usernameController.dispose();
//     phoneController.dispose();
//     ageController.dispose();
//     super.onClose();
//   }
// }
