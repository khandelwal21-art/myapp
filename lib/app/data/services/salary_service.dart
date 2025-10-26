import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:myapp/app/data/models/salary_model.dart';


class SalaryService extends GetxService {
  final _box = GetStorage();
  final _storageKey = 'salaries';

  final RxList<Salary> salaries = <Salary>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadSalaries();
  }

  void _loadSalaries() {
    final List<dynamic>? storedSalaries = _box.read<List<dynamic>>(_storageKey);
    if (storedSalaries != null) {
      salaries.assignAll(storedSalaries.map((e) => Salary.fromJson(e as Map<String, dynamic>)).toList());
    }
  }

  void _saveSalaries() {
    _box.write(_storageKey, salaries.map((s) => s.toJson()).toList());
  }

  void addSalary(Salary salary) {
    salaries.add(salary);
    _saveSalaries();
  }

  void updateSalary(Salary salary) {
    final index = salaries.indexWhere((s) => s.id == salary.id);
    if (index != -1) {
      salaries[index] = salary;
      _saveSalaries();
    }
  }

  void deleteSalary(String id) {
    salaries.removeWhere((s) => s.id == id);
    _saveSalaries();
  }
}
