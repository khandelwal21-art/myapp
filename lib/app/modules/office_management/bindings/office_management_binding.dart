import 'package:get/get.dart';

import '../controllers/office_management_controller.dart';

class OfficeManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OfficeManagementController>(
      () => OfficeManagementController(),
    );
  }
}
