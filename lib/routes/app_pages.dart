import 'package:get/get.dart';

import '../modules/add_transaction/add_transaction_binding.dart';
import '../modules/add_transaction/add_transaction_screen.dart';
import '../modules/analytics/analytics_binding.dart';
import '../modules/analytics/analytics_screen.dart';
import '../modules/dashboard/dashboard_binding.dart';
import '../modules/dashboard/dashboard_screen.dart';
import '../modules/profile/profile_binding.dart';
import '../modules/profile/profile_screen.dart';
import '../modules/transaction_list/transaction_list_binding.dart';
import '../modules/transaction_list/transaction_list_screen.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const DASHBOARD = _Paths.DASHBOARD;
  static const ADD_TRANSACTION = _Paths.ADD_TRANSACTION;
  static const TRANSACTION_LIST = _Paths.TRANSACTION_LIST;
  static const ANALYTICS = _Paths.ANALYTICS;
  static const PROFILE = _Paths.PROFILE;

  static final routes = [
    GetPage(name: _Paths.DASHBOARD, page: () => DashboardScreen(), binding: DashboardBinding()),
    GetPage(name: _Paths.ADD_TRANSACTION, page: () => AddTransactionScreen(), binding: AddTransactionBinding()),
    GetPage(name: _Paths.TRANSACTION_LIST, page: () => TransactionListScreen(), binding: TransactionListBinding()),
    GetPage(name: _Paths.ANALYTICS, page: () => AnalyticsScreen(), binding: AnalyticsBinding()),
    GetPage(name: _Paths.PROFILE, page: () => ProfileScreen(), binding: ProfileBinding()),
  ];
}
