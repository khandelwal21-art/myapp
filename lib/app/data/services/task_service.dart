// ignore_for_file: unrelated_type_equality_checks

import 'package:get/get.dart';
import 'package:myapp/app/data/models/task_model.dart';

class TaskService extends GetxService {
  final tasks = <Task>[
    Task(
      id: 1,
      title: 'Complete project proposal',
      description: 'Finalize and submit the proposal for the new project.',
      startTime: DateTime(2023, 10, 26, 9, 0),
      endTime: DateTime(2023, 10, 26, 12, 0),
      isTodayTask: true,
    ),
    Task(
      id: 2,
      title: 'Team meeting',
      description: 'Weekly team sync-up meeting.',
      startTime: DateTime(2023, 10, 26, 14, 0),
      endTime: DateTime(2023, 10, 26, 15, 0),
      isTodayTask: true,
    ),
  ].obs;

  void addTask(Task task) {
    tasks.add(task);
  }

  void updateTask(Task task) {
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
    }
  }

  void deleteTask(String id) {
    tasks.removeWhere((t) => t.id == id);
  }
}
