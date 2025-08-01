import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/utils/local_storage/local_storage_service.dart';
import '../../../core/utils/local_storage/store_key_const.dart';
import '../../../core/utils/services/api_service.dart';
import '../../../core/utils/services/urls.dart';
import '../../bottom_nav_bar.dart';
import '../models/login_model.dart';
import '../views/loginView.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  RxBool isPasswordSaved = false.obs;
  RxBool isPasswordVisible = false.obs;

  String? loggedInUsername;

  @override
  void onInit() {
    super.onInit();
    loadSavedCredentials();
  }

  void loadSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('saved_username');
    final savedPassword = prefs.getString('saved_password');

    if (savedEmail != null && savedPassword != null) {
      emailController.text = savedEmail;
      passwordController.text = savedPassword;
      isPasswordSaved.value = true;
    }
  }

  Future<LoginModel?> fetchLogin(String email, String password) async {
    // 1. Input validation
    if (email.isEmpty || password.isEmpty) {
      EasyLoading.showError("Please enter both email and password.");
      return null;
    }

    // 2. Show loading
    EasyLoading.show(status: "Logging in...");

    var body = {
      "email": email,
      "password": password,
    };

    try {
      final response = await ApiService().postRequest(Urls.loginUrl, body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final loginModel = LoginModel.fromJson(data);

        if (loginModel.success == true) {
          if (isPasswordSaved.value) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString("saved_username", email);
            await prefs.setString("saved_password", password);
          }

          await LocalStorageService.setData(
            storeKey: StoreKeyConst.loginKay,
            obj: loginModel,
          );

          EasyLoading.dismiss();
          Get.offAll(() => const BottomNavBar());

          return loginModel;
        } else {
          EasyLoading.showError(loginModel.message ?? "Invalid credentials.");
          return null;
        }
      } else {
        EasyLoading.showError("Server error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("API Error: $e");
      EasyLoading.showError("Something went wrong. Please try again.");
      return null;
    } finally {
      EasyLoading.dismiss();
    }
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }
}
