import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTaskScreenAppBar extends StatelessWidget {
  const CustomTaskScreenAppBar({
    super.key, required this.title, this.subtitle, required this.level,
  });

  final String title;
  final String? subtitle;
  final String level;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60.h,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(   /// It has nothing to do...added this just for fix the alignment
            'Lv 100',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          Column(
            children: [
              SizedBox(height: 5.h),
              Text(
                title,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                subtitle!,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Text('Lv $level')
        ],
      ),
    );
  }
}