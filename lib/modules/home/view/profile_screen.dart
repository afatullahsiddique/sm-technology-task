import 'package:code/modules/login/models/login_model.dart';
import 'package:code/modules/login/views/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../core/utils/helpers/helper.dart';
import '../../../core/utils/local_storage/local_storage_service.dart';
import '../../../core/utils/local_storage/store_key_const.dart';
import '../../login/views/loginView.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  LoginModel loginModel = LoginModel();


  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 0), () async {
      loginModel = await Helper.loginData();
      setState(() {

      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E0F1C),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 50.r,
                backgroundImage: AssetImage('assets/profile_picture.png'),
              ),
              SizedBox(height: 16.h),
              Text(
                loginModel.data?.name ?? '',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                loginModel.data?.email ?? '',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 32.h),
              _settingItem(Icons.edit, "Edit Profile", () {
                // Handle edit profile
              }),
              _settingItem(Icons.lock_outline, "Change Password", () {
                Get.to(() => ResetPassword());
              }),
              _settingItem(Icons.logout, "Logout", () async {
                final confirmed = await Get.dialog<bool>(
                  AlertDialog(
                    title: Text("Confirm Logout"),
                    content: Text("Are you sure you want to log out?"),
                    actions: [
                      TextButton(
                        child: Text("Cancel"),
                        onPressed: () => Get.back(result: false),
                      ),
                      TextButton(
                        child: Text("Logout"),
                        onPressed: () => Get.back(result: true),
                      ),
                    ],
                  ),
                );

                if (confirmed == true) {
                  await LocalStorageService.removedData(storeKey: StoreKeyConst.loginKay);
                  Get.offAll(() => LoginView());
                }
              }),
            ],
          ),
        ),
      ),
    );
  }


  Widget _settingItem(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: Color(0xFF1E1F2F),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20.sp),
              SizedBox(width: 16.w),
              Expanded(
                child: Text(title, style: TextStyle(color: Colors.white, fontSize: 16.sp)),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFF5DA6FF),
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(6.w),
                child: Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }


}
