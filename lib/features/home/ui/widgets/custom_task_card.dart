import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:josuesos/config/constants/app_icons.dart';

import '../../../../core/theme/app_colors.dart';

class CustomTaskCard extends StatelessWidget {
  const CustomTaskCard({
    super.key,
    required this.taskTitle,
    required this.taskDescription,
    required this.taskPoints,
    required this.isCompleted,
  });

  final String taskTitle;
  final String taskDescription;
  final String taskPoints;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (isCompleted)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Column(
                  children: [
                    SvgPicture.asset(AppIcons.completedSVG),
                    SizedBox(height: 8.h),
                    _buildTaskPointsStyle(),
                  ],
                ),
              ),
              SizedBox(width: 4.w),
            ],
          ),
        Card(
          elevation: 5,
          shadowColor: isCompleted ? AppColors.primaryColor : Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Container(
            width: 250.w,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.secondaryFieldColor,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  taskTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  taskDescription,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 20.h),
                Align(
                  alignment: Alignment.bottomRight,
                  child: isCompleted ? Text('Completed', style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 18.sp),) : _buildTaskPointsStyle(),
                ),
              ],
            ),
          ),
        ),
        if(!isCompleted)
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Column(
              children: List.generate(3, (index) => Card(
                elevation: 5,
                shadowColor: isCompleted ? AppColors.primaryColor : Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Container(
                  width: 8.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: AppColors.secondaryFieldColor,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
              ),),
            ),
          )
      ],
    );
  }

  Widget _buildTaskPointsStyle() {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return LinearGradient(
          colors: [AppColors.primaryColor, Colors.black],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(bounds);
      },
      child: Text(
        '$taskPoints pts',
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
