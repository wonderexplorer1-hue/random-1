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

  TaskModel copyWith({
    String? id,
    String? taskTitle,
    String? taskDescription,
    bool? isCompleted,
    int? taskPoint,
  }) {
    return TaskModel(
      id: id ?? this.id,
      taskTitle: taskTitle ?? this.taskTitle,
      taskDescription: taskDescription ?? this.taskDescription,
      isCompleted: isCompleted ?? this.isCompleted,
      taskPoint: taskPoint ?? this.taskPoint,
    );
  }
}
