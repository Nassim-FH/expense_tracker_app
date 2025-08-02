part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const DASHBOARD = _Paths.DASHBOARD;
  static const ADD_TRANSACTION = _Paths.ADD_TRANSACTION;
  static const TRANSACTION_LIST = _Paths.TRANSACTION_LIST;
  static const ANALYTICS = _Paths.ANALYTICS;
  static const PROFILE = _Paths.PROFILE;
}

abstract class _Paths {
  _Paths._();
  static const DASHBOARD = '/dashboard';
  static const ADD_TRANSACTION = '/add-transaction';
  static const TRANSACTION_LIST = '/transaction-list';
  static const ANALYTICS = '/analytics';
  static const PROFILE = '/profile';
}
