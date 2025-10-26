import 'package:get/get.dart';
import 'package:myapp/app/data/models/office_model.dart';

class OfficeService extends GetxService {
  final tasks = <OfficeTask>[
    OfficeTask(
      id: '1',
      taskName: 'Order new office supplies',
      dueDate: DateTime(2023, 11, 15),
      isComplete: false,
    ),
    OfficeTask(
      id: '2',
      taskName: 'Arrange for office cleaning',
      dueDate: DateTime(2023, 10, 30),
      isComplete: true,
    ),
  ].obs;

  void addTask(OfficeTask task) {
    tasks.add(task);
  }

  void updateTask(OfficeTask task) {
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
    }
  }

  void deleteTask(String id) {
    tasks.removeWhere((t) => t.id == id);
  }
}