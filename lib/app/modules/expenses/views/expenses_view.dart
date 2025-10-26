// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:myapp/app/data/models/expense_model.dart';
import 'package:myapp/app/modules/expenses/controllers/expenses_controller.dart';
import 'package:intl/intl.dart';

class ExpensesView extends GetView<ExpensesController> {
  const ExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expense Manager', style: GoogleFonts.lato()),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildChart(),
            _buildFilterSortControls(),
            _buildDateRangeFilter(),
            Obx(() {
              if (controller.filteredExpenses.isEmpty) {
                return Center(
                    child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Text('No expenses found.',
                      style: GoogleFonts.openSans()),
                ));
              }
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.filteredExpenses.length,
                itemBuilder: (context, index) {
                  final expense = controller.filteredExpenses[index];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: Icon(expense.category.icon,
                          size: 40, color: Theme.of(context).primaryColor),
                      title: Text(
                        expense.description,
                        style: GoogleFonts.lato(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${expense.category.displayName} - ${DateFormat.yMd().add_jm().format(expense.timestamp)}',
                        style: GoogleFonts.openSans(),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '\$${expense.amount.toStringAsFixed(2)}',
                            style: GoogleFonts.robotoMono(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.redAccent,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.grey),
                            onPressed: () =>
                                _showAddEditExpenseDialog(expense: expense),
                          ),
                        ],
                      ),
                      onLongPress: () => _showDeleteDialog(expense.id),
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEditExpenseDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildChart() {
    return Obx(() {
      if (controller.categoryWiseExpenseData.isEmpty) {
        return const SizedBox(height: 20);
      }
      return Container(
        height: 250,
        padding: const EdgeInsets.all(16),
        child: PieChart(
          PieChartData(
            sections: controller.categoryWiseExpenseData.entries.map((entry) {
              final category = entry.key;
              final amount = entry.value;
              return PieChartSectionData(
                color: category.color,
                value: amount,
                title: '\$${amount.toStringAsFixed(0)}',
                radius: 80,
                titleStyle: GoogleFonts.robotoMono(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [const Shadow(color: Colors.black, blurRadius: 2)],
                ),
              );
            }).toList(),
            sectionsSpace: 4,
            centerSpaceRadius: 40,
            pieTouchData:
                PieTouchData(touchCallback: (event, pieTouchResponse) {}),
          ),
        ),
      );
    });
  }

  Widget _buildFilterSortControls() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Obx(() => ActionChip(
                avatar: Icon(controller.sortBy.value == 'date'
                    ? (controller.isAscending.value
                        ? Icons.arrow_upward
                        : Icons.arrow_downward)
                    : null),
                label: Text('Sort by Date', style: GoogleFonts.openSans()),
                onPressed: () => controller.setSortBy('date'),
                backgroundColor:
                    controller.sortBy.value == 'date' ? Colors.blue.shade100 : null,
              )),
          Obx(() => ActionChip(
                avatar: Icon(controller.sortBy.value == 'amount'
                    ? (controller.isAscending.value
                        ? Icons.arrow_upward
                        : Icons.arrow_downward)
                    : null),
                label: Text('Sort by Amount', style: GoogleFonts.openSans()),
                onPressed: () => controller.setSortBy('amount'),
                backgroundColor: controller.sortBy.value == 'amount'
                    ? Colors.blue.shade100
                    : null,
              )),
          Obx(() => DropdownButton<ExpenseCategory?>(
                hint: Text('Filter', style: GoogleFonts.openSans()),
                value: controller.selectedCategory.value,
                items: [
                  const DropdownMenuItem<ExpenseCategory?>(
                    value: null,
                    child: Text('All'),
                  ),
                  ...ExpenseCategory.values.map((category) {
                    return DropdownMenuItem<ExpenseCategory?>(
                      value: category,
                      child: Text(category.displayName,
                          style: GoogleFonts.openSans()),
                    );
                  }),
                ],
                onChanged: (value) {
                  controller.setCategoryFilter(value);
                },
              )),
        ],
      ),
    );
  }

  Widget _buildDateRangeFilter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.calendar_today),
            label: Obx(() => Text(controller.startDate.value == null
                ? 'Start Date'
                : DateFormat.yMd().format(controller.startDate.value!))),
            onPressed: () async {
              DateTime? pickedDate = await showDatePicker(
                context: Get.context!,
                initialDate: controller.startDate.value ?? DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime.now(),
              );
              if (pickedDate != null) {
                controller.setDateRange(pickedDate, controller.endDate.value);
              }
            },
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.calendar_today),
            label: Obx(() => Text(controller.endDate.value == null
                ? 'End Date'
                : DateFormat.yMd().format(controller.endDate.value!))),
            onPressed: () async {
              DateTime? pickedDate = await showDatePicker(
                context: Get.context!,
                initialDate: controller.endDate.value ?? DateTime.now(),
                firstDate: controller.startDate.value ?? DateTime(2000),
                lastDate: DateTime.now(),
              );
              if (pickedDate != null) {
                controller.setDateRange(controller.startDate.value, pickedDate);
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.clear, color: Colors.red),
            onPressed: () => controller.setDateRange(null, null),
            tooltip: 'Clear Date Range',
          ),
        ],
      ),
    );
  }

  void _showAddEditExpenseDialog({Expense? expense}) {
    final isEditing = expense != null;
    final descriptionController =
        TextEditingController(text: expense?.description ?? '');
    final amountController =
        TextEditingController(text: expense?.amount.toString() ?? '');
    final selectedCategory =
        Rx<ExpenseCategory>(expense?.category ?? ExpenseCategory.other);

    Get.dialog(AlertDialog(
      title:
          Text(isEditing ? 'Edit Expense' : 'Add Expense', style: GoogleFonts.lato()),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => DropdownButtonFormField<ExpenseCategory>(
                  value: selectedCategory.value,
                  decoration: InputDecoration(
                      labelText: 'Category',
                      labelStyle: GoogleFonts.openSans()),
                  items: ExpenseCategory.values.map((category) {
                    return DropdownMenuItem<ExpenseCategory>(
                      value: category,
                      child: Text(category.displayName,
                          style: GoogleFonts.openSans()),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) selectedCategory.value = value;
                  },
                )),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                  labelText: 'Description',
                  labelStyle: GoogleFonts.openSans()),
            ),
            TextField(
              controller: amountController,
              decoration: InputDecoration(
                  labelText: 'Amount', labelStyle: GoogleFonts.openSans()),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel', style: GoogleFonts.openSans())),
        ElevatedButton(
          onPressed: () {
            final description = descriptionController.text;
            final amount = double.tryParse(amountController.text) ?? 0.0;
            if (isEditing) {
              final updatedExpense = Expense(
                id: expense.id,
                category: selectedCategory.value,
                amount: amount,
                description: description,
                timestamp: expense.timestamp,
              );
              controller.updateExpense(updatedExpense);
            } else {
              controller.addExpense(
                category: selectedCategory.value,
                amount: amount,
                description: description,
                timestamp: DateTime.now(),
              );
            }
            Get.back();
          },
          child: Text(isEditing ? 'Update' : 'Add',
              style: GoogleFonts.openSans()),
        ),
      ],
    ));
  }

  void _showDeleteDialog(String id) {
    Get.dialog(AlertDialog(
      title: Text('Delete Expense', style: GoogleFonts.lato()),
      content: Text('Are you sure you want to delete this expense?',
          style: GoogleFonts.openSans()),
      actions: [
        TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel', style: GoogleFonts.openSans())),
        ElevatedButton(
          onPressed: () {
            controller.deleteExpense(id);
            Get.back();
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
          child: Text('Delete', style: GoogleFonts.openSans(color: Colors.white)),
        ),
      ],
    ));
  }
}
