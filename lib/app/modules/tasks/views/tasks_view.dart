import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/tasks/controllers/tasks_controller.dart';
import 'package:myapp/app/routes/app_pages.dart';

class TasksView extends GetView<TasksController> {
  const TasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Today\'s Tasks'),
        centerTitle: true,
      ),
      body: Obx(
        () => ListView.separated(
          itemCount: controller.tasks.length,
          separatorBuilder: (context, index) => const Divider(),
          itemBuilder: (context, index) {
            final task = controller.tasks[index];
            return ListTile(
              title: Text(task.title),
              subtitle: Text(task.description),
              onTap: () => Get.toNamed(Routes.TASK_DETAIL, arguments: task),
              trailing: Checkbox(
                value: task.isDone,
                onChanged: (value) {
                  controller.toggleTaskStatus(task.id);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
