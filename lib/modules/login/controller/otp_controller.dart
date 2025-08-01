import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../../core/utils/services/api_service.dart';
import '../../../core/utils/services/urls.dart';
import '../../bottom_nav_bar.dart';

class OtpController extends GetxController {
  RxBool isPasswordVisible = false.obs;

  Future<void> verifyOTP(String email, String otp) async {
    // Input validation
    if (email.trim().isEmpty || otp.trim().isEmpty) {
      EasyLoading.showError("Please enter your OTP.");
      return;
    }

    EasyLoading.show(status: "Verifying...");

    final body = {
      "email": email.trim(),
      "otp": otp.trim(),
    };

    try {
      final response = await ApiService().putRequest(Urls.otpVerifyUrl, body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final bool success = data['success'] ?? false;
        final String message = data['message'] ?? "OTP verification failed.";

        if (success) {
          EasyLoading.showSuccess(message);
          Get.offAll(() => const BottomNavBar());
        } else {
          EasyLoading.showError(message);
        }
      } else {
        EasyLoading.showError("Server error (${response.statusCode})");
      }
    } catch (e) {
      print("Error verifying OTP: $e");
      EasyLoading.showError("Something went wrong. Please try again.");
    } finally {
      EasyLoading.dismiss();
    }
  }

  void togglePasswordVisibility() {
    isPasswordVisible.toggle(); // cleaner syntax
  }
}
