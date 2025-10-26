import 'package:get/get.dart';
import 'package:myapp/app/data/models/task_model.dart';
import 'package:myapp/app/data/services/task_service.dart';

class TasksController extends GetxController {
  final TaskService _taskService = Get.find<TaskService>();

  var tasks = <Task>[].obs;

  @override
  void onInit() {
    super.onInit();
    tasks.assignAll(_taskService.tasks);
  }

  void addTask(Task task) {
    _taskService.addTask(task);
    tasks.assignAll(_taskService.tasks);
  }

  void updateTask(Task task) {
    _taskService.updateTask(task);
    tasks.assignAll(_taskService.tasks);
  }

  void deleteTask(String id) {
    _taskService.deleteTask(id);
    tasks.assignAll(_taskService.tasks);
  }

  void toggleTaskStatus(int id) {}
}
