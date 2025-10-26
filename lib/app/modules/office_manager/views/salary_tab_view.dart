// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:myapp/app/data/models/employee_model.dart';
import 'package:myapp/app/data/models/salary_model.dart';
import 'package:myapp/app/modules/office_manager/controllers/office_manager_controller.dart';

class SalaryTabView extends GetView<OfficeManagerController> {
  const SalaryTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Obx(() {
        if (controller.salaryService.salaries.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.money_off, size: 80, color: Colors.grey),
                SizedBox(height: 16),
                Text('No salary records found.'),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: controller.salaryService.salaries.length,
          itemBuilder: (context, index) {
            final salary = controller.salaryService.salaries[index];
            // Safely find the employee.
            final employee = controller.employeeService.employees.firstWhere(
              (e) => e.id == salary.employeeId,
              orElse: () => Employee(
                id: '',
                name: 'Unknown Employee',
                role: 'N/A',
                department: 'N/A',
                startDate: DateTime.now(),
              ),
            );

            return Card(
              elevation: 4.0,
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16.0),
                leading: CircleAvatar(
                  backgroundColor: colorScheme.primaryContainer,
                  child: Icon(
                    Icons.person,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                title: Text(
                  employee.name,
                  style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    'Pay Date: ${DateFormat.yMMMd().format(salary.payDate)}',
                    style: textTheme.bodyMedium,
                  ),
                ),
                trailing: Text(
                  NumberFormat.currency(symbol: '\$ ').format(salary.amount),
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddSalaryDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Salary'),
      ),
    );
  }

  void _showAddSalaryDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final amountController = TextEditingController();
    final Rx<Employee?> selectedEmployee = Rx<Employee?>(null);

    Get.dialog(
      AlertDialog(
        title: const Text('Add New Salary'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Employee Dropdown
              Obx(() => DropdownButtonFormField<Employee?>(
                    value: selectedEmployee.value, // Corrected property
                    items: controller.employeeService.employees
                        .map((Employee employee) {
                      return DropdownMenuItem<Employee>(
                        value: employee,
                        child: Text(employee.name),
                      );
                    }).toList(),
                    onChanged: (Employee? newValue) {
                      selectedEmployee.value = newValue;
                    },
                    decoration: const InputDecoration(
                      labelText: 'Employee',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value == null ? 'Please select an employee' : null,
                  )),
              const SizedBox(height: 16),
              // Amount Text Field
              TextFormField(
                controller: amountController,
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  prefixText: '\$ ',
                  border: OutlineInputBorder(),
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate() &&
                  selectedEmployee.value != null) {
                final newSalary = Salary(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  employeeId: selectedEmployee.value!.id,
                  amount: double.parse(amountController.text),
                  payDate: DateTime.now(),
                );
                controller.salaryService.addSalary(newSalary);
                Get.back();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
