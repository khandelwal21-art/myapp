import 'package:get/get.dart';
import 'package:myapp/app/modules/salary_manager/controllers/salary_manager_controller.dart';

class SalaryManagerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SalaryManagerController>(
      () => SalaryManagerController(),
    );
  }
}
