import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/employees/controllers/employees_controller.dart';

class EmployeesView extends GetView<EmployeesController> {
  const EmployeesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employees'),
        centerTitle: true,
      ),
      body: Obx(() => ListView.builder(
            itemCount: controller.employees.length,
            itemBuilder: (context, index) {
              final employee = controller.employees[index];
              return ListTile(
                title: Text(employee.name),
                subtitle: Text(employee.department),
              );
            },
          )),
    );
  }
}
