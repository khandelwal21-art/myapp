import 'package:get/get.dart';
import 'package:myapp/app/modules/expense_manager/controllers/expense_manager_controller.dart';

class ExpenseManagerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExpenseManagerController>(
      () => ExpenseManagerController(),
    );
  }
}
