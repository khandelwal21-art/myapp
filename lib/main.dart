
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/services/notification_service.dart';
import 'package:myapp/app/routes/app_pages.dart';

void main() async {
  // Ensure that plugin services are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize and register the NotificationService
  final notificationService = NotificationService();
  await notificationService.init();
  Get.put(notificationService);

  runApp(
    GetMaterialApp(
      title: "Office Management App",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
    ),
  );
}
