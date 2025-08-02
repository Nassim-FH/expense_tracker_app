import 'package:get/get.dart';
import '../../models/transaction.dart';

class AnalyticsController extends GetxController {
  final _transactions = <Transaction>[].obs;
  final _selectedPeriod = 'This Month'.obs;
  final _isLoading = false.obs;

  // Getters
  List<Transaction> get transactions => _transactions;
  String get selectedPeriod => _selectedPeriod.value;
  bool get isLoading => _isLoading.value;

  final periodOptions = ['This Week', 'This Month', 'This Year'];

  @override
  void onInit() {
    super.onInit();
    loadAnalyticsData();
  }

  void loadAnalyticsData() {
    _isLoading.value = true;

    Future.delayed(const Duration(milliseconds: 500), () {
      _loadMockTransactions();
      _isLoading.value = false;
    });
  }

  void _loadMockTransactions() {
    _transactions.value = [
      Transaction(
        id: '1',
        amount: 250.00,
        type: 'expense',
        category: 'Groceries',
        date: DateTime.now().subtract(const Duration(days: 1)),
        note: 'Weekly groceries',
      ),
      Transaction(
        id: '2',
        amount: 2600.00,
        type: 'income',
        category: 'Salary',
        date: DateTime.now().subtract(const Duration(days: 2)),
        note: 'Monthly salary',
      ),
      Transaction(
        id: '3',
        amount: 13.99,
        type: 'expense',
        category: 'Subscription',
        date: DateTime.now().subtract(const Duration(days: 3)),
        note: 'Spotify premium',
      ),
      Transaction(
        id: '4',
        amount: 120.00,
        type: 'expense',
        category: 'Clothes',
        date: DateTime.now().subtract(const Duration(days: 4)),
        note: 'New shirt',
      ),
      Transaction(
        id: '5',
        amount: 45.50,
        type: 'expense',
        category: 'Transportation',
        date: DateTime.now().subtract(const Duration(days: 5)),
        note: 'Gas',
      ),
      Transaction(
        id: '6',
        amount: 25.00,
        type: 'expense',
        category: 'Entertainment',
        date: DateTime.now().subtract(const Duration(days: 6)),
        note: 'Movie tickets',
      ),
    ];
  }

  void setPeriod(String period) {
    _selectedPeriod.value = period;
    // In a real app, you would filter transactions based on the selected period
  }

  double getTotalIncome() {
    return _transactions
        .where((transaction) => transaction.type == 'income')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);
  }

  double getTotalExpenses() {
    return _transactions
        .where((transaction) => transaction.type == 'expense')
        .fold(0.0, (sum, transaction) => sum + transaction.amount);
  }

  double getNetIncome() {
    return getTotalIncome() - getTotalExpenses();
  }

  Map<String, double> getExpensesByCategory() {
    Map<String, double> categoryExpenses = {};

    for (var transaction in _transactions) {
      if (transaction.type == 'expense') {
        categoryExpenses[transaction.category] = (categoryExpenses[transaction.category] ?? 0) + transaction.amount;
      }
    }

    return categoryExpenses;
  }

  List<MapEntry<String, double>> getTopCategories({int limit = 5}) {
    final categoryExpenses = getExpensesByCategory();
    final sortedEntries = categoryExpenses.entries.toList()..sort((a, b) => b.value.compareTo(a.value));

    return sortedEntries.take(limit).toList();
  }

  double getCategoryPercentage(String category) {
    final categoryExpenses = getExpensesByCategory();
    final totalExpenses = getTotalExpenses();

    if (totalExpenses == 0) return 0;

    return ((categoryExpenses[category] ?? 0) / totalExpenses) * 100;
  }

  List<Transaction> getRecentTransactions({int limit = 5}) {
    final sortedTransactions = List<Transaction>.from(_transactions)..sort((a, b) => b.date.compareTo(a.date));

    return sortedTransactions.take(limit).toList();
  }

  // Simple savings rate calculation
  double getSavingsRate() {
    final income = getTotalIncome();
    if (income == 0) return 0;

    return (getNetIncome() / income) * 100;
  }

  // Average daily spending
  double getAverageDailySpending() {
    final expenses = getTotalExpenses();
    const daysInMonth = 30; // Simplified calculation

    return expenses / daysInMonth;
  }
}
