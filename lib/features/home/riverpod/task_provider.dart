import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:josuesos/features/home/data/model/task_model.dart';
import 'package:josuesos/features/home/riverpod/task_state.dart';

final taskProvider = StateNotifierProvider<TaskStateNotifier, TaskState>((ref) => TaskStateNotifier());

class TaskStateNotifier extends StateNotifier<TaskState> {
  TaskStateNotifier() : super(TaskState(
    taskList: [
      TaskModel(id: '1', taskDescription: 'Amanta is eating two oranges', taskTitle: 'Read the line', isCompleted: false, taskPoint: 300),
      TaskModel(id: '2', taskDescription: 'Amanta is eating two oranges', taskTitle: 'Read the line', isCompleted: false, taskPoint: 300),
      TaskModel(id: '3', taskDescription: 'Amanta is eating two oranges', taskTitle: 'Read the line', isCompleted: true, taskPoint: 300),
      TaskModel(id: '4', taskDescription: 'Amanta is eating two oranges', taskTitle: 'Read the line', isCompleted: true, taskPoint: 300),
      TaskModel(id: '5', taskDescription: 'Amanta is eating two oranges', taskTitle: 'Read the line', isCompleted: true, taskPoint: 300),
    ],
    completedTaskList: [],
  )){
    _initializeCompletedTasks();
  }

  void _initializeCompletedTasks() {
    final completedList = state.taskList.where((task) => task.isCompleted).toList();
    state = state.copyWith(completedTaskList: completedList);
  }

  void completedList() {
    state = state.copyWith(completedTaskList: _completedList(state.taskList));
  }

  List<TaskModel> _completedList(List<TaskModel> taskList) {
    final completedList = taskList.where((task) => task.isCompleted == true).toList();
    return completedList;
  }

  void markTaskAsCompleted(String taskId) {
    state = state.copyWith(
      taskList: state.taskList.map((task) {
        if (task.id == taskId) {
          return task.copyWith(isCompleted: true);
        }
        return task;
      }).toList(),
    );
    _initializeCompletedTasks();
  }
}