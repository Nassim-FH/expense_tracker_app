import 'package:get/get.dart';

import '../../models/transaction.dart';

class TransactionListController extends GetxController {
  final _transactions = <Transaction>[].obs;
  final _filteredTransactions = <Transaction>[].obs;
  final _selectedFilter = 'All'.obs;
  final _isLoading = false.obs;

  // Getters
  List<Transaction> get transactions => _filteredTransactions;
  String get selectedFilter => _selectedFilter.value;
  bool get isLoading => _isLoading.value;

  final filterOptions = ['All', 'Income', 'Expense'];

  @override
  void onInit() {
    super.onInit();
    loadTransactions();
  }

  void loadTransactions() {
    _isLoading.value = true;

    // Simulate loading data
    Future.delayed(const Duration(milliseconds: 500), () {
      _loadMockTransactions();
      _applyFilter();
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
        note: 'Weekly groceries shopping',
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
        note: 'Spotify premium subscription',
      ),
      Transaction(
        id: '4',
        amount: 120.00,
        type: 'expense',
        category: 'Clothes',
        date: DateTime.now().subtract(const Duration(days: 4)),
        note: 'New shirt from mall',
      ),
      Transaction(
        id: '5',
        amount: 45.50,
        type: 'expense',
        category: 'Transportation',
        date: DateTime.now().subtract(const Duration(days: 5)),
        note: 'Gas for car',
      ),
      Transaction(
        id: '6',
        amount: 500.00,
        type: 'income',
        category: 'Freelance',
        date: DateTime.now().subtract(const Duration(days: 6)),
        note: 'Website development project',
      ),
      Transaction(
        id: '7',
        amount: 25.00,
        type: 'expense',
        category: 'Entertainment',
        date: DateTime.now().subtract(const Duration(days: 7)),
        note: 'Movie tickets',
      ),
      Transaction(
        id: '8',
        amount: 75.00,
        type: 'expense',
        category: 'Healthcare',
        date: DateTime.now().subtract(const Duration(days: 8)),
        note: 'Doctor visit',
      ),
    ];
  }

  void setFilter(String filter) {
    _selectedFilter.value = filter;
    _applyFilter();
  }

  void _applyFilter() {
    if (_selectedFilter.value == 'All') {
      _filteredTransactions.value = List.from(_transactions);
    } else {
      _filteredTransactions.value = _transactions
          .where((transaction) => transaction.type.toLowerCase() == _selectedFilter.value.toLowerCase())
          .toList();
    }

    // Sort by date (newest first)
    _filteredTransactions.sort((a, b) => b.date.compareTo(a.date));
  }

  void refreshTransactions() {
    loadTransactions();
  }

  void deleteTransaction(String id) {
    _transactions.removeWhere((transaction) => transaction.id == id);
    _applyFilter();

    Get.snackbar(
      'Success',
      'Transaction deleted successfully',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.error,
      colorText: Get.theme.colorScheme.onError,
    );
  }

  double getTotalAmount() {
    return _filteredTransactions.fold(0.0, (sum, transaction) {
      return transaction.type == 'income' ? sum + transaction.amount : sum - transaction.amount;
    });
  }

  int getTransactionCount() {
    return _filteredTransactions.length;
  }
}
