import 'package:code/modules/home/view/profile_screen.dart';
import 'package:code/modules/login/models/login_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../core/utils/helpers/helper.dart';

class HomeScreenn extends StatefulWidget {
  const HomeScreenn({super.key});

  @override
  State<HomeScreenn> createState() => _HomeScreennState();
}

class _HomeScreennState extends State<HomeScreenn> {
  bool isEditing = false;

  // Sample editable data
  String businessName = "My Business Name";
  String brandName = "My Brand";
  String panNumber = "ABCDE1234F";
  String category = "Fashion & Clothing";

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
        child: SingleChildScrollView(
          padding:  EdgeInsets.all(16.w),
          child: Column(
            children: [
              _header(),
              SizedBox(height: 20.h),
              _businessCard(),
              SizedBox(height: 16.h),
              _editableCard(),
              SizedBox(height: 16.h),
              _taskCard("Task 3"),
              SizedBox(height: 16.h),
              _taskCard("Task 4"),
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Center(
          child: GestureDetector(
            onTap: () {
              Get.to(() => ProfileScreen());
            },
            child: CircleAvatar(
              radius: 30.r,
              backgroundImage: AssetImage('assets/profile_picture.png'),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome Back",
              style: TextStyle(color: Colors.white, fontSize: 16.sp),
            ),
            Text(
              loginModel.data?.name ?? '',
              style: TextStyle(
                color: Color(0xFF5DA6FF),
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _businessCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("My Business", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              SizedBox(height: 8.h),
              Text("- Business Name", style: TextStyle(color: Colors.black54)),
              Text("- Brand Name...", style: TextStyle(color: Colors.black54)),
            ],
          ),
          Text(
            "20-10-3035",
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _editableCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text("Title", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              Spacer(),
              GestureDetector(
                child: Icon(Icons.calendar_today, color: Colors.black54, size: 20.sp),
              ),
            ],
          ),

          SizedBox(height: 12.h),
          isEditing
              ? Column(
            children: [
              _textField("Business Name", businessName, (val) => setState(() => businessName = val)),
              _textField("Brand Name", brandName, (val) => setState(() => brandName = val)),
              _textField("PAN Number", panNumber, (val) => setState(() => panNumber = val)),
              _textField("Category", category, (val) => setState(() => category = val)),
            ],
          )
              : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("- $businessName", style: TextStyle(color: Colors.black54)),
              Text("- $brandName", style: TextStyle(color: Colors.black54)),
              Text("- $panNumber", style: TextStyle(color: Colors.black54)),
              Text("- $category", style: TextStyle(color: Colors.black54)),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => isEditing = !isEditing),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Center(
                      child: Text(
                        isEditing ? "Cancel" : "Edit",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    // Save logic goes here
                    setState(() => isEditing = false);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      color: Color(0xFF5DA6FF),
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Center(
                      child: Text("Save", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _textField(String label, String initialValue, Function(String) onChanged) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: TextField(
        style: TextStyle(color: Colors.black54),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.black54),
          border: OutlineInputBorder(),
        ),
        controller: TextEditingController(text: initialValue),
        onChanged: onChanged,
      ),
    );
  }

  Widget _taskCard(String taskName) {
    return Container(
      padding: EdgeInsets.all(16.w),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(taskName, style: TextStyle(color: Colors.black54)),
    );
  }

}
