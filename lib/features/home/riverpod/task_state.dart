import 'package:josuesos/features/home/data/model/task_model.dart';

class TaskState {
  final List<TaskModel> taskList;
  final List<TaskModel> completedTaskList;

  TaskState({
    required this.taskList,
    required this.completedTaskList,
  });

  TaskState copyWith({
    List<TaskModel>? taskList,
    List<TaskModel>? completedTaskList,
  }) {
    return TaskState(
      taskList: taskList ?? this.taskList,
      completedTaskList: completedTaskList ?? this.completedTaskList,
    );
  }
}