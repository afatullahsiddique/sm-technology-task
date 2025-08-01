import 'dart:convert';
import 'package:code/modules/login/views/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../../core/utils/services/api_service.dart';
import '../../../core/utils/services/urls.dart';
import '../model/signup_model.dart';

class SignupController extends GetxController {
  var isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Future<void> onInit() async {
    super.onInit();

  }

  Future<dynamic> createUser() async {

    var body = SignupModel(
      fullName: fullNameController.text,
      email: emailController.text,
      password: passwordController.text,
    );

    print(body.toJson());

    try {
      EasyLoading.show(status: 'Creating Users...');

      var response = await ApiService().postRequest(
        Urls.userRegistrationUrl,
        body.toJson(),
      );

      print(response.body);
      print(response.request!.url);
      print(response.statusCode.runtimeType);

      final responseBody = jsonDecode(response.body);

      print(responseBody["success"]);

      if(responseBody["success"]==true){
        print(response.statusCode);
        EasyLoading.showSuccess('OTP sent via your email successfully');
        Get.to(() => const OtpScreen(), arguments: {'email': emailController.text});
        return responseBody;
      } else {
        print("Error: ${response.statusCode}");
        EasyLoading.showError('Something went wrong');
        return null;
      }
    } catch (e) {
      EasyLoading.showError('Failed to create customer');
      print("API Error: $e");
      return null;
    } finally {
      EasyLoading.dismiss();
    }
  }

}
