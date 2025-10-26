// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/dashboard/views/dashboard_view.dart';
import 'package:myapp/app/modules/expenses/views/expenses_view.dart';
import 'package:myapp/app/modules/home/controllers/home_controller.dart';
import 'package:myapp/app/modules/office/views/office_view.dart';
import 'package:myapp/app/modules/office_manager/views/office_manager_view.dart';
import 'package:myapp/app/modules/salaries/views/salaries_view.dart';
import 'package:myapp/app/modules/tasks/views/tasks_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Obx(() => IndexedStack(
            index: controller.selectedIndex.value,
            children:const [
               DashboardView(),
              TasksView(),
               ExpensesView(),
              SalariesView(),
              OfficeView(),
               OfficeManagerView(),
            ],
          )),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.task),
                label: 'Task',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.money),
                label: 'Expense',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.wallet),
                label: 'Salary',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.work),
                label: 'Office',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.manage_accounts),
                label: 'Office Manager',
              ),
            ],
            currentIndex: controller.selectedIndex.value,
            selectedItemColor: colorScheme.primary,
            unselectedItemColor: colorScheme.onSurface.withOpacity(0.6),
            onTap: controller.onItemTapped,
          )),
    );
  }
}
