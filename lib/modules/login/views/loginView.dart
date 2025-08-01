import 'package:code/modules/login/views/forget_password_screen.dart';
import 'package:code/modules/signup/views/signup_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controller/login_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  var controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1A1A2E),
              Color(0xFF121222),
              Color(0xFF0C0C1E),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 32.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top Section (Logo + Text + Fields)
                Column(
                  children: [
                    SizedBox(height: 40.h),
                    Text(
                      'Login Here',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Start your journey to mastering money with fun,\ninteractive lessons today!',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 40.h),

                    SizedBox(height: 20.h),
                    _buildTextField('Email', controller: controller.emailController),
                    SizedBox(height: 20.h),
                    _buildTextField('Password', controller: controller.passwordController, isObscure: true),
                    SizedBox(height: 20.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          // Navigate to Forget Password page
                          Get.to(() => ForgetPasswordScreen());
                        },
                        child: Text(
                          "Forget Password",
                          style: TextStyle(
                            color: Color(0xFF5DA9FF),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )


                  ],
                ),

                // Bottom Section (Terms, Button, Log In)
                Column(
                  children: [
                    SizedBox(height: 20.h),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: 'By continuing, you agree to the Boundless Inc ',
                        style: TextStyle(color: Colors.white70, fontSize: 12.sp),
                        children: [
                          TextSpan(
                            text: 'Terms & Conditions',
                            style: TextStyle(color: Colors.lightBlueAccent),
                          ),
                          TextSpan(
                            text: ' and ',
                          ),
                          TextSpan(
                            text: 'Privacy Policy.',
                            style: TextStyle(color: Colors.lightBlueAccent),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                    GestureDetector(
                      onTap: () {
                        controller.fetchLogin(
                          controller.emailController.text,
                          controller.passwordController.text,
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: Color(0xFF5DA9FF),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Login',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20.h),
                    RichText(
                      text: TextSpan(
                        text: "Already have an account? ",
                        style: TextStyle(color: Colors.white70, fontSize: 13.sp),
                        children: [
                          TextSpan(
                            text: "Sign Up",
                            style: TextStyle(
                              color: Color(0xFF5DA9FF),
                              fontWeight: FontWeight.w600,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                // Navigate to SignUp page using GetX
                                Get.to(() => SignUpScreen());
                              },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

          ),
        ),
      ),
    );
  }

  // Reusable text field builder
  Widget _buildTextField(String hint,
      {bool isObscure = false, required TextEditingController controller}) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Color(0x1E212E), // Dark background
        borderRadius: BorderRadius.circular(16), // Rounded corners
        border: Border.all(
          color: Colors.white24, // Slight white border
          width: 1.2,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.white70,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white60, fontSize: 16),
          isCollapsed: true,
        ),
      ),
    );
  }



  @override
  void dispose() {
    controller.emailController.dispose();
    controller.passwordController.dispose();
    super.dispose();
  }
}