class TaskModel {
  final String id;
  final String taskTitle;
  final String taskDescription;
  final bool isCompleted;
  final int taskPoint;

  TaskModel({
    required this.id,
    required this.taskDescription,
    required this.taskTitle,
    required this.isCompleted,
    required this.taskPoint,
  });
}
