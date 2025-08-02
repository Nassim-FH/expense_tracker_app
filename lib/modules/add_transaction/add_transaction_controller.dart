import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/transaction.dart';

class AddTransactionController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final amountController = TextEditingController();
  final noteController = TextEditingController();

  final _selectedType = 'expense'.obs;
  final _selectedCategory = ''.obs;
  final _selectedDate = DateTime.now().obs;
  final _isLoading = false.obs;

  // Getters
  String get selectedType => _selectedType.value;
  String get selectedCategory => _selectedCategory.value;
  DateTime get selectedDate => _selectedDate.value;
  bool get isLoading => _isLoading.value;

  // Categories based on type
  List<String> get expenseCategories => [
    'Groceries',
    'Transportation',
    'Entertainment',
    'Clothes',
    'Healthcare',
    'Education',
    'Subscription',
    'Other',
  ];

  List<String> get incomeCategories => ['Salary', 'Freelance', 'Investment', 'Business', 'Gift', 'Other'];

  List<String> get currentCategories => _selectedType.value == 'expense' ? expenseCategories : incomeCategories;

  @override
  void onInit() {
    super.onInit();
    _selectedCategory.value = expenseCategories.first;
  }

  @override
  void onClose() {
    amountController.dispose();
    noteController.dispose();
    super.onClose();
  }

  void setTransactionType(String type) {
    _selectedType.value = type;
    // Reset category when type changes
    _selectedCategory.value = currentCategories.first;
  }

  void setCategory(String category) {
    _selectedCategory.value = category;
  }

  void setDate(DateTime date) {
    _selectedDate.value = date;
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate.value) {
      _selectedDate.value = picked;
    }
  }

  bool _validateForm() {
    if (!formKey.currentState!.validate()) {
      return false;
    }

    if (_selectedCategory.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a category',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    return true;
  }

  Future<void> saveTransaction() async {
    if (!_validateForm()) return;

    _isLoading.value = true;

    try {
      final transaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        amount: double.parse(amountController.text),
        type: _selectedType.value,
        category: _selectedCategory.value,
        date: _selectedDate.value,
        note: noteController.text.trim(),
      );

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      Get.snackbar(
        'Success',
        'Transaction saved successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Clear form
      _clearForm();

      // Go back to previous screen
      Get.back();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save transaction: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  void _clearForm() {
    amountController.clear();
    noteController.clear();
    _selectedType.value = 'expense';
    _selectedCategory.value = expenseCategories.first;
    _selectedDate.value = DateTime.now();
  }

  String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an amount';
    }

    final amount = double.tryParse(value);
    if (amount == null) {
      return 'Please enter a valid number';
    }

    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }

    return null;
  }
}
