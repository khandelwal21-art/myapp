import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/office_management_controller.dart';

class OfficeManagementView extends GetView<OfficeManagementController> {
  const OfficeManagementView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OfficeManagementView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'OfficeManagementView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
