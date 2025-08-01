import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../../core/utils/services/api_service.dart';
import '../../../core/utils/services/urls.dart';
import '../../bottom_nav_bar.dart';

class ResetPasswordController extends GetxController {
  // Reactive variables for state management
  RxBool isPasswordVisible = false.obs;

  Future<void> resetPassword(String email, String password) async {
    // Input validation
    if (email.isEmpty || password.isEmpty) {
      EasyLoading.showError("Please enter both email and new password.");
      return;
    }

    EasyLoading.show(status: "Updating password...");

    final body = {
      "email": email,
      "password": password,
    };

    try {
      final response = await ApiService().putRequest(Urls.updatePasswordUrl, body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final success = data['success'] ?? false;
        final message = data['message'] ?? "Password update failed.";

        if (success) {
          EasyLoading.showSuccess(message);
          Get.offAll(() => const BottomNavBar());
        } else {
          EasyLoading.showError(message);
        }
      } else {
        EasyLoading.showError("Server error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error updating password: $e");
      EasyLoading.showError("Something went wrong. Please try again.");
    } finally {
      EasyLoading.dismiss();
    }
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }
}
