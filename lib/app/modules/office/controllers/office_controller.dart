import 'package:get/get.dart';
import 'package:myapp/app/data/models/office_model.dart';
import 'package:myapp/app/data/services/office_service.dart';

class OfficeController extends GetxController {
  final OfficeService _officeService = Get.find<OfficeService>();

  var tasks = <OfficeTask>[].obs;

  @override
  void onInit() {
    super.onInit();
    tasks.assignAll(_officeService.tasks);
  }

  void addTask(OfficeTask task) {
    _officeService.addTask(task);
    tasks.assignAll(_officeService.tasks);
  }

  void updateTask(OfficeTask task) {
    _officeService.updateTask(task);
    tasks.assignAll(_officeService.tasks);
  }

  void deleteTask(String id) {
    _officeService.deleteTask(id);
    tasks.assignAll(_officeService.tasks);
  }
}
