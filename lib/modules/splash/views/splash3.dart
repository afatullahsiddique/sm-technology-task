import 'dart:math' as math;

import 'package:code/core/utils/local_storage/local_storage_service.dart';
import 'package:code/core/utils/local_storage/store_key_const.dart';
import 'package:code/modules/login/views/loginView.dart';
import 'package:code/modules/splash/views/splash3.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../bottom_nav_bar.dart';

class SplashScreen3 extends StatelessWidget {
  const SplashScreen3({super.key});

  Future<bool> _checkLoginStatus() async {
    final data = await LocalStorageService.getData(storeKey: StoreKeyConst.loginKay);
    await Future.delayed(Duration(seconds: 3)); // simulate splash delay
    return data != null;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkLoginStatus(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return SplashUI();
        }

        if (snapshot.data == true) {
          return BottomNavBar();
        } else {
          return LoginView();
        }
      },
    );

  }
}

class SplashUI extends StatelessWidget {
  const SplashUI({super.key});

  final List<Map<String, dynamic>> bubbles = const [
    {"image": "assets/Frame1.png", "top": 70.0, "left": 40.0, "size": 60.0},
    {"image": "assets/Frame2.png", "top": 150.0, "right": -10.0, "size": 60.0},
    {"image": "assets/Frame3.png", "top": 200.0, "left": 160.0, "size": 110.0},
    {"image": "assets/Frame4.png", "top": 350.0, "right": 50.0, "size": 70.0},
    {"image": "assets/Frame5.png", "top": 400.0, "left": -10.0, "size": 130.0},
    {"image": "assets/Frame7.png", "top": 500.0, "left": 200.0, "size": 60.0},
  ];

  final List<Map<String, double>> dots = const [
    {"top": 50.0, "left": 100.0},
    {"top": 400.0, "left": 120.0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/Splash.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Dark overlay
          Container(color: Colors.black.withOpacity(0.01)),

          // Curved line using CustomPaint
          Positioned.fill(
            child: CustomPaint(
              painter: CurvePainter(),
            ),
          ),

          // Circle images
          ...bubbles.map((bubble) {
            return Positioned(
              top: bubble["top"],
              left: bubble.containsKey("left") ? bubble["left"] : null,
              right: bubble.containsKey("right") ? bubble["right"] : null,
              child: CircleAvatar(
                radius: bubble["size"] / 2,
                backgroundImage: AssetImage(bubble["image"]),
              ),
            );
          }),

          // Decorative dots
          ...dots.map((dot) {
            return Positioned(
              top: dot["top"],
              left: dot["left"],
              child: Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  shape: BoxShape.circle,
                ),
              ),
            );
          }),

          // Text and button (optional decorative content)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 40.0, left: 20, right: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(color: Colors.white, fontSize: 16.sp),
                      children: [
                        TextSpan(
                          text: 'Empowerment',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.pinkAccent,
                          ),
                        ),
                        TextSpan(text: ' and control \n'),
                        TextSpan(text: 'over the user\'s '),
                        TextSpan(
                          text: 'drinking habits.',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.pinkAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(math.pi), // Rotates the swipe direction
                    child: Container(
                      height: 50.h,
                      width: 1.sw,
                      decoration: BoxDecoration(
                        color: Color(0xFF5DA9FF),
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: SwipeButton.expand(
                        activeThumbColor: Colors.transparent,
                        activeTrackColor: Colors.transparent,
                        thumb: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.rotationY(math.pi), // Rotate thumb back to normal
                          child: Container(
                            width: 34.w,
                            height: 34.h,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.double_arrow_rounded,
                              color: Color(0xFF5DA9FF),
                              size: 20.sp,
                            ),
                          ),
                        ),
                        child: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.rotationY(math.pi), // Rotate text back to normal
                          child: Center(
                            child: Text(
                              "Let's Explore",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        onSwipe: () {
                          // Get.to(() => SplashScreen3());
                        },
                      ),
                    ),
                  ),




                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Painter class remains the same
class CurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blueAccent
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height * 0.4);
    path.quadraticBezierTo(size.width * 0.1, size.height * 0.3,
        size.width * 0.4, size.height * 0.20);
    path.quadraticBezierTo(size.width * 0.7, size.height * 0.11,
        size.width, size.height * 0.5);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
