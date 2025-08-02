import 'package:get/get.dart';

import '../../models/transaction.dart';

class DashboardController extends GetxController {
  // Observable variables
  final _totalBalance = 0.0.obs;
  final _totalIncome = 0.0.obs;
  final _totalExpenses = 0.0.obs;
  final _transactions = <Transaction>[].obs;
  final _isLoading = false.obs;

  // Getters
  double get totalBalance => _totalBalance.value;
  double get totalIncome => _totalIncome.value;
  double get totalExpenses => _totalExpenses.value;
  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  void loadDashboardData() {
    _isLoading.value = true;

    // Simulate loading mock data
    Future.delayed(const Duration(milliseconds: 500), () {
      _loadMockData();
      _calculateTotals();
      _isLoading.value = false;
    });
  }

  void _loadMockData() {
    _transactions.value = [
      Transaction(
        id: '1',
        amount: 250.00,
        type: 'expense',
        category: 'Groceries',
        date: DateTime.now().subtract(const Duration(days: 2)),
        note: 'Weekly groceries',
      ),
      Transaction(
        id: '2',
        amount: 13.99,
        type: 'expense',
        category: 'Subscription',
        date: DateTime.now().subtract(const Duration(days: 4)),
        note: 'Spotify premium',
      ),
      Transaction(
        id: '3',
        amount: 120.00,
        type: 'expense',
        category: 'Clothes',
        date: DateTime.now().subtract(const Duration(days: 5)),
        note: 'New shirt',
      ),
      Transaction(
        id: '4',
        amount: 2600.00,
        type: 'income',
        category: 'Salary',
        date: DateTime.now().subtract(const Duration(days: 1)),
        note: 'Monthly salary',
      ),
    ];
  }

  void _calculateTotals() {
    double income = 0.0;
    double expenses = 0.0;

    for (var transaction in _transactions) {
      if (transaction.type == 'income') {
        income += transaction.amount;
      } else {
        expenses += transaction.amount;
      }
    }

    _totalIncome.value = income;
    _totalExpenses.value = expenses;
    _totalBalance.value = income - expenses;
  }

  void refreshData() {
    loadDashboardData();
  }

  Map<String, double> getCategoryData() {
    Map<String, double> categoryTotals = {};

    for (var transaction in _transactions) {
      if (transaction.type == 'expense') {
        categoryTotals[transaction.category] = (categoryTotals[transaction.category] ?? 0) + transaction.amount;
      }
    }

    return categoryTotals;
  }
}
