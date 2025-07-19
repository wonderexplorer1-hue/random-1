import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:josuesos/features/profile/ui/widgets/circular_progress_widget.dart';
import 'package:josuesos/features/profile/ui/widgets/header_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                style: TextStyle(fontSize: 20.w, fontWeight: FontWeight.w500),
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}
