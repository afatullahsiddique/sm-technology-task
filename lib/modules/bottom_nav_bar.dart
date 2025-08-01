import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'home/view/calander.dart';
import 'home/view/home_screen.dart';
import 'home/view/profile_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    HomeScreenn(),
    TaskCalendarScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _navItem(IconData icon, String label, int index) {
    bool isActive = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: isActive
            ? EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)
            : EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: isActive ? Color(0xFF5DA6FF) : Color(0xFF2A2E45),
          borderRadius: BorderRadius.circular(isActive ? 32 : 28),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            if (isActive)
              Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _bottomNavBar() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.w, horizontal: 24.h),
      decoration: BoxDecoration(
        color: Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(60.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _navItem(Icons.home, "Home", 0),
          _navItem(Icons.calendar_today_outlined, "Date", 1),
          _navItem(Icons.more_horiz, "More", 2),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F1120),
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: _bottomNavBar(),
    );
  }
}
