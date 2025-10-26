import 'package:get/get.dart';
import 'package:myapp/app/data/services/task_service.dart';
import 'package:myapp/app/modules/tasks/controllers/tasks_controller.dart';

class TasksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaskService>(
      () => TaskService(),
    );
    Get.lazyPut<TasksController>(
      () => TasksController(),
    );
  }
}
