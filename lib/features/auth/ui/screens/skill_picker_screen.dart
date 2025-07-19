import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:josuesos/features/auth/ui/widgets/skill_card.dart';

class SkillPickerScreen extends StatelessWidget {
  final List<Map<String, String>> skills = [
    {
      'skill': 'Productivity & Focus',
      'authors': 'James Clear - Cal Newport - Steve Jobs - Elon Musk',
      'image': 'assets/images/pick_one.png',
    },
    {
      'skill': 'Public Speaking',
      'authors': 'James Clear - Cal Newport - Steve Jobs - Elon Musk',
      'image': 'assets/images/pick_one.png',
    },
    {
      'skill': 'Creative Writing',
      'authors': 'James Clear - Cal Newport - Steve Jobs - Elon Musk',
      'image': 'assets/images/pick_one.png',
    },
    {
      'skill': 'Fitness & Health',
      'authors': 'James Clear - Cal Newport - Steve Jobs - Elon Musk',
      'image': 'assets/images/pick_one.png',
    },
    {
      'skill': 'Language Learning',
      'authors': 'James Clear - Cal Newport - Steve Jobs - Elon Musk',
      'image': 'assets/images/pick_one.png',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 60.h),
            Text(
              'Choose a skill to learn',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: skills.length,
                itemBuilder: (context, index) {
                  return SkillCard(
                    skill: skills[index]['skill']!,
                    authors: skills[index]['authors']!,
                    image: skills[index]['image']!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class SkillCard extends StatelessWidget {
  final String skill;
  final String authors;
  final String image;

  SkillCard({
    required this.skill,
    required this.authors,
    required this.image,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.w),
      ),
      elevation: 4,
      child: Container(
        height: 180.h,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.4),
              BlendMode.darken,
            ),
          ),
          borderRadius: BorderRadius.circular(32.w),
        ),
        child: Padding(
          padding: EdgeInsets.all(0),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                child: Text(
                  skill,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Positioned(
                bottom: 0.h,
                left: 0.w,
                right: 0.w,
                child: Container(
                  height: 70.h,
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20.w),
                      bottomRight: Radius.circular(20.w),
                    ),
                  ),
                  padding: EdgeInsets.all(12.0.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Motivational Authors:',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        authors,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}