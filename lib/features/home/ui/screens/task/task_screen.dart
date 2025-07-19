import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:josuesos/config/constants/app_icons.dart';
import 'package:josuesos/routes/routes_name.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../data/model/task_model.dart';
import '../../../riverpod/task_provider.dart';
import '../../widgets/custom_motivation_card.dart';
import '../../widgets/custom_task_card.dart';
import '../../widgets/custom_task_screen_app_bar.dart';

class TaskScreen extends ConsumerWidget {
  const TaskScreen({super.key});

  void _onTapTask(context, WidgetRef ref, TaskModel task) {
    showDialog(context: context, barrierColor: Colors.black.withOpacity(0.7), builder: (context) {
      return AlertDialog(
        title: Text(task.taskTitle, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),),
        content: Text(task.taskDescription, style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14.sp),),
        actions: [
          ElevatedButton(onPressed: () {
            ref.read(taskProvider.notifier).markTaskAsCompleted(task.id);
            context.pop();
          }, style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor), child: Text('Ask', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp, color: Colors.black),),),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTaskScreenAppBar(title: 'Learning Language', subtitle: 'English', level: '100',),
                SizedBox(height: 20.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40.h, width: 40.w, child: SvgPicture.asset(AppIcons.motivationSVG),),
                    SizedBox(width: 16.w),
                    CustomMotivationCard(description: 'Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem Lorem',),
                  ],
                ),
                SizedBox(height: 20.h),
                Consumer(
                  builder: (context, ref, child) {
                    final tasks = ref.watch(taskProvider);
                    return GestureDetector(
                      onTap: () {context.go(RoutesName.homeTaskHistory);},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text('Tasks', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 16.sp,),),
                              SizedBox(width: 4.w),
                              SizedBox(height: 20.h, width: 20.w, child: SvgPicture.asset(AppIcons.taskSVG),),
                            ],
                          ),
                          Text('Completed ${tasks.completedTaskList.length}/${tasks.taskList.length}', style: TextStyle(fontWeight: FontWeight.w400, color: Colors.black, fontSize: 14.sp,),),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.h),
                Consumer(
                  builder: (context, ref, child) {
                    final tasks = ref.watch(taskProvider);
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: tasks.taskList.length,
                      separatorBuilder: (context, index) => SizedBox(height: 20.h),
                      itemBuilder: (context, index) {
                        final task = tasks.taskList[index];
                        return GestureDetector(
                          onTap: () {
                            task.isCompleted == false
                                ? _onTapTask(context, ref, task)
                                : null;
                          },
                          child: CustomTaskCard(
                            taskTitle: task.taskTitle,
                            taskDescription: task.taskDescription,
                            taskPoints: task.taskPoint.toString(),
                            isCompleted: task.isCompleted,
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
