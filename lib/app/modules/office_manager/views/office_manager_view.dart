import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/office_manager/controllers/office_manager_controller.dart';
import 'package:myapp/app/modules/office_manager/views/salary_tab_view.dart';

class OfficeManagerView extends GetView<OfficeManagerController> {
  const OfficeManagerView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 1,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Office Manager'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Salary'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            SalaryTabView(),
          ],
        ),
      ),
    );
  }
}
