import 'package:get/get.dart';
import 'package:myapp/app/modules/employees/controllers/employees_controller.dart';

class EmployeeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EmployeesController>(
      () => EmployeesController(),
    );
  }
}
