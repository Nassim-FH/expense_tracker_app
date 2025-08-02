import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'modules/dashboard/dashboard_binding.dart';
import 'modules/dashboard/dashboard_screen.dart';
import 'routes/app_pages.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Smart Budget',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      initialRoute: AppPages.DASHBOARD,
      getPages: AppPages.routes,
      home: DashboardScreen(),
      initialBinding: DashboardBinding(),
    );
  }
}
