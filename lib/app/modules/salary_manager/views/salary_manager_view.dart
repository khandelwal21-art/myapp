// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/salary_manager/controllers/salary_manager_controller.dart';

class SalaryManagerView extends GetView<SalaryManagerController> {
  const SalaryManagerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Salary Manager'),
        centerTitle: true,
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.salaries.length,
          itemBuilder: (context, index) {
            final salary = controller.salaries[index];
            return Card(
              margin: EdgeInsets.all(8.0),
              child: ListTile(
                title: Text('Employee ID: ${salary.employeeId}'),
                subtitle: Text('Date: ${salary.date.toLocal()}'),
                trailing: Text('\$${salary.amount.toStringAsFixed(2)}'),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSalaryDialog(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void _showAddSalaryDialog(BuildContext context) {
    final employeeIdController = TextEditingController();
    final amountController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add Salary'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: employeeIdController,
                decoration: InputDecoration(labelText: 'Employee ID'),
              ),
              TextField(
                controller: amountController,
                decoration: InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                controller.addSalary(
                  employeeIdController.text,
                  double.parse(amountController.text),
                );
                Get.back();
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
