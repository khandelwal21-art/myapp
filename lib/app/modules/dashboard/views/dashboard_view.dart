import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:myapp/app/modules/dashboard/controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSummaryTiles(),
            const SizedBox(height: 24),
            _buildExpenseChart(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryTiles() {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildSummaryCard(
          title: 'Today',
          amount: controller.totalExpensesToday,
          icon: Icons.today,
          color: Colors.redAccent,
        ),
        _buildSummaryCard(
          title: 'This Month',
          amount: controller.totalExpensesThisMonth,
          icon: Icons.calendar_month,
          color: Colors.blueAccent,
        ),
        _buildSummaryCard(
          title: 'This Year',
          amount: controller.totalExpensesThisYear,
          icon: Icons.calendar_today,
          color: Colors.greenAccent,
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required RxDouble amount,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 4),
            Obx(
              () => Text(
                '\$${amount.value.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpenseChart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Expense Distribution',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 300,
          child: Obx(() {
            if (controller.expenseDistribution.isEmpty) {
              return const Center(child: Text('No expense data for the chart.'));
            }
            return PieChart(
              PieChartData(
                sections: _generatePieChartSections(),
                centerSpaceRadius: 60,
                sectionsSpace: 4,
              ),
            );
          }),
        ),
      ],
    );
  }

  List<PieChartSectionData> _generatePieChartSections() {
    final List<Color> colors = [
      Colors.blue.shade400,
      Colors.red.shade400,
      Colors.green.shade400,
      Colors.orange.shade400,
      Colors.purple.shade400,
    ];

    int colorIndex = 0;
    return controller.expenseDistribution.entries.map((entry) {
      final category = entry.key;
      final amount = entry.value;
      final color = colors[colorIndex++ % colors.length];

      return PieChartSectionData(
        color: color,
        value: amount,
        title: '\$${amount.toStringAsFixed(0)}\n${category.displayName}',
        radius: 80,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }
}
