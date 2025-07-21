// pick_skill.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../routes/routes_name.dart';
import '../riverpod/skill_provider.dart';

class PickSkill extends ConsumerWidget {
  const PickSkill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skillList = ref.watch(skillListProvider);

    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 50),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Choose a skill to learn",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: skillList.length,
              itemBuilder: (context, index) {
                final skill = skillList[index];
                return Padding(
                  padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 10),
                  child: GestureDetector(
                    onTap: () {
                      context.go(RoutesName.selectedSkill);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 90.h,
                            width: double.infinity,
                            padding: EdgeInsets.only(top: 35.h, left: 20.w),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(skill.image),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(10),
                                topLeft: Radius.circular(10),
                              ),
                            ),
                            child: Text(
                              skill.title,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.only(
                              left: 17.w,
                              top: 6.h,
                              bottom: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xff1A1A1A),
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  skill.description,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  skill.authors,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
