import 'package:code/modules/login/views/loginView.dart';
import 'package:code/modules/signup/views/signup_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controller/login_controller.dart';
import '../controller/reset_password_controller.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});


  @override
  State<ResetPassword> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ResetPassword> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  var controller = Get.put(ResetPasswordController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0C0C1E),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Section (Logo + Text + Fields)
              Column(
                children: [
                  SizedBox(height: 40.h),
                  Text(
                    'Reset Password Here',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                   SizedBox(height: 10.h),
                   Text(
                    'Reset your account password here',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white70,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 40.h),

                  SizedBox(height: 20.h),
                  _buildTextField('New Password', newPasswordController, isObscure: true),
                  SizedBox(height: 20.h),
                  _buildTextField('Confirm Password', confirmPasswordController, isObscure: true),

                ],
              ),

              // Bottom Section (Terms, Button, Log In)
              Column(
                children: [
                  SizedBox(height: 20.h),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => LoginView());
                    },
                    child: Container(
                      width: double.infinity,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: Color(0xFF5DA9FF),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child:  Center(
                        child: TextButton(
                          onPressed: () {
                            controller.resetPassword(
                              newPasswordController.text,
                              confirmPasswordController.text,
                            );
                          },
                          child: Text(
                            'Reset Password',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

            ],
          ),

        ),
      ),
    );
  }

  // Reusable text field builder
  Widget _buildTextField(String hint, TextEditingController controller, {bool isObscure = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54),
        ),
      ),
    );
  }


  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}