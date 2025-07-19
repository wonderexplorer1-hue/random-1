import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:josuesos/features/profile/ui/widgets/circular_progress_widget.dart';
import 'package:josuesos/features/profile/ui/widgets/header_widget.dart';

import '../widgets/gradient_progress_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: HeaderWidget(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircularProgressWidget(progress: 100),
            Center(
              child: Text(
                "Josue Sossou",
                style: TextStyle(fontSize: 24.w, fontWeight: FontWeight.w600),
              ),
            ),

            SizedBox(height: 20.h),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Skills",
                style: TextStyle(
                  fontSize: 20.w,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 30.0, right: 10.0),
                  child: Text(
                    "Learning language (English)",
                    style: TextStyle(
                      fontSize: 16.w,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Text(
                    "Lv 100",
                    style: TextStyle(
                      fontSize: 16.w,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(width: 20.w),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 30.0,
                right: 86.0,
                top: 16.0,
              ),
              child: CustomGradientProgressBar(),
            ),
          ],
        ),
      ),
    );
  }
}
