// ignore_for_file: constant_identifier_names

part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const HOME = _Paths.HOME;
  static const EMPLOYEES = _Paths.EMPLOYEES;
  static const TASKS = _Paths.TASKS;
  static const TASK_DETAIL = _Paths.TASK_DETAIL;
  static const EXPENSES = _Paths.EXPENSES;
  static const OFFICE = _Paths.OFFICE;
  static const SALARY = _Paths.SALARY;
}

abstract class _Paths {
  static const HOME = '/home';
  static const EMPLOYEES = '/employees';
  static const TASKS = '/tasks';
  static const TASK_DETAIL = '/task-detail';
  static const EXPENSES = '/expenses';
  static const OFFICE = '/office';
  static const SALARY = '/salary';
}
