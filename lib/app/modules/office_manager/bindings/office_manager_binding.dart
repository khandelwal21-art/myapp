import 'package:get/get.dart';
import 'package:myapp/app/data/services/employee_service.dart';
import 'package:myapp/app/data/services/salary_service.dart';
import 'package:myapp/app/modules/office_manager/controllers/office_manager_controller.dart';

class OfficeManagerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EmployeeService>(() => EmployeeService());
    Get.lazyPut<SalaryService>(() => SalaryService());
    Get.lazyPut<OfficeManagerController>(
      () => OfficeManagerController(),
    );
  }
}
