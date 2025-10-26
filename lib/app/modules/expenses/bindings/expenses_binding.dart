import 'package:get/get.dart';
import 'package:myapp/app/data/services/expense_service.dart';
import 'package:myapp/app/modules/expenses/controllers/expenses_controller.dart';

class ExpensesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExpensesController>(
      () => ExpensesController(),
    );
    Get.lazyPut<ExpenseService>(
      () => ExpenseService(),
    );
  }
}
