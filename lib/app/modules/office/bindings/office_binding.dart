import 'package:get/get.dart';
import 'package:myapp/app/modules/office/controllers/office_controller.dart';

class OfficeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OfficeController>(
      () => OfficeController(),
    );
  }
}
