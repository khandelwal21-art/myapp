import 'package:get/get.dart';
import 'package:myapp/app/data/services/salary_service.dart';
import 'package:myapp/app/modules/salary/controllers/salary_controller.dart';

class SalaryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SalaryController>(
      () => SalaryController(),
    );
    Get.lazyPut<SalaryService>(
      () => SalaryService(),
    );
  }
}