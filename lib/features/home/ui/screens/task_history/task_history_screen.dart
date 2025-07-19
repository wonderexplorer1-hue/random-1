import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:josuesos/features/home/riverpod/task_provider.dart';
import 'package:josuesos/features/home/ui/widgets/custom_task_card.dart';
import 'package:josuesos/features/home/ui/widgets/custom_task_screen_app_bar.dart';
import 'package:josuesos/routes/routes_name.dart';

class TaskHistoryScreen extends ConsumerWidget {
  const TaskHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) => context.go(RoutesName.homeTask),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTaskScreenAppBar(title: 'Learning Language', level: '100', subtitle: 'English'),
                SizedBox(height: 20.h),
                Text('Task History', style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.w600)),
                SizedBox(height: 8.h),
                Consumer(
                  builder: (context, ref, child) {
                    final completedTasks = ref.watch(taskProvider).completedTaskList;
                    return Expanded(
                      child: ListView.separated(
                        itemCount: completedTasks.length,
                        separatorBuilder: (context, index) => SizedBox(height: 16.h),
                        itemBuilder: (context, index) {
                          final task = completedTasks[index];
                          return CustomTaskCard(
                            taskTitle: task.taskTitle,
                            taskDescription: task.taskDescription,
                            taskPoints: task.taskPoint.toString(),
                            isCompleted: task.isCompleted,
                          );
                        },
                      ),
                    );
                  }
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
