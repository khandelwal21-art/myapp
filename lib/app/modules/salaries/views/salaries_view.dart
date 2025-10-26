import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/app/data/models/salary_model.dart';
import 'package:myapp/app/modules/salaries/controllers/salaries_controller.dart';
import 'package:intl/intl.dart';

class SalariesView extends GetView<SalariesController> {
  const SalariesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Salaries', style: GoogleFonts.lato()),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildReportSection(),
          Expanded(
            child: Obx(() {
              if (controller.salaries.isEmpty) {
                return Center(
                  child: Text('No salaries recorded yet.',
                      style: GoogleFonts.openSans()),
                );
              }
              return ListView.builder(
                itemCount: controller.salaries.length,
                itemBuilder: (context, index) {
                  final salary = controller.salaries[index];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: const Icon(Icons.monetization_on, size: 40, color: Colors.green),
                      title: Text(
                        'Employee ID: ${salary.employeeId}',
                        style: GoogleFonts.lato(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Paid on: ${DateFormat.yMd().format(salary.payDate)}',
                        style: GoogleFonts.openSans(),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '\$${salary.amount.toStringAsFixed(2)}',
                            style: GoogleFonts.robotoMono(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.green,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.grey),
                            onPressed: () => _showAddEditSalaryDialog(salary: salary),
                          ),
                           IconButton(
                            icon: const Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: () => _showDeleteDialog(salary.id),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEditSalaryDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildReportSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey.shade200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Obx(() => _buildReportCard(
              'This Month', '\$${controller.totalMonthlySalary.value.toStringAsFixed(2)}')),
          Obx(() => _buildReportCard(
              'This Year', '\$${controller.totalYearlySalary.value.toStringAsFixed(2)}')),
        ],
      ),
    );
  }

  Widget _buildReportCard(String title, String value) {
    return Column(
      children: [
        Text(title, style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.robotoMono(fontSize: 20, color: Colors.green, fontWeight: FontWeight.bold)),
      ],
    );
  }


  void _showAddEditSalaryDialog({Salary? salary}) {
    final isEditing = salary != null;
    final employeeIdController = TextEditingController(text: salary?.employeeId ?? '');
    final amountController = TextEditingController(text: salary?.amount.toString() ?? '');
    final payDate = Rx<DateTime>(salary?.payDate ?? DateTime.now());

    Get.dialog(AlertDialog(
      title: Text(isEditing ? 'Edit Salary' : 'Add Salary', style: GoogleFonts.lato()),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: employeeIdController,
              decoration: InputDecoration(labelText: 'Employee ID', labelStyle: GoogleFonts.openSans()),
            ),
            TextField(
              controller: amountController,
              decoration: InputDecoration(labelText: 'Amount', labelStyle: GoogleFonts.openSans()),
              keyboardType: TextInputType.number,
            ),
            Obx(() => TextButton.icon(
                  icon: const Icon(Icons.calendar_today),
                  label: Text('Pay Date: ${DateFormat.yMd().format(payDate.value)}'),
                  onPressed: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: Get.context!,
                      initialDate: payDate.value,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101),
                    );
                    if (pickedDate != null) {
                      payDate.value = pickedDate;
                    }
                  },
                )),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: Text('Cancel', style: GoogleFonts.openSans())),
        ElevatedButton(
          onPressed: () {
            final employeeId = employeeIdController.text;
            final amount = double.tryParse(amountController.text) ?? 0.0;

            if (isEditing) {
              final updatedSalary = Salary(
                id: salary.id,
                employeeId: employeeId,
                amount: amount,
                payDate: payDate.value,
              );
              controller.updateSalary(updatedSalary);
            } else {
              controller.addSalary(
                employeeId: employeeId,
                amount: amount,
                payDate: payDate.value,
              );
            }
            Get.back();
          },
          child: Text(isEditing ? 'Update' : 'Add', style: GoogleFonts.openSans()),
        ),
      ],
    ));
  }

  void _showDeleteDialog(String id) {
    Get.dialog(AlertDialog(
      title: Text('Delete Salary', style: GoogleFonts.lato()),
      content: Text('Are you sure you want to delete this salary entry?', style: GoogleFonts.openSans()),
      actions: [
        TextButton(onPressed: () => Get.back(), child: Text('Cancel', style: GoogleFonts.openSans())),
        ElevatedButton(
          onPressed: () {
            controller.deleteSalary(id);
            Get.back();
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
          child: Text('Delete', style: GoogleFonts.openSans(color: Colors.white)),
        ),
      ],
    ));
  }
}
