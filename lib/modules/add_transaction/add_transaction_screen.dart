import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../utils/responsive_helper.dart';
import '../../widgets/responsive_widgets.dart';
import 'add_transaction_controller.dart';

class AddTransactionScreen extends GetView<AddTransactionController> {
  const AddTransactionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: ResponsiveText(
          'ADD TRANSACTION',
          type: ResponsiveTextType.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        toolbarHeight: ResponsiveHelper.appBarHeight(context),
        leading: ResponsiveIconButton(icon: Icons.arrow_back, onPressed: () => Get.back()),
      ),
      body: Obx(
        () => controller.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ResponsiveLayout(
                mobile: _buildMobileLayout(context),
                tablet: _buildTabletLayout(context),
                desktop: _buildDesktopLayout(context),
                child: _buildMobileLayout(context),
              ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: context.responsivePadding,
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAmountField(context),
            SizedBox(height: context.spacing),
            _buildTypeSelector(context),
            SizedBox(height: context.spacing),
            _buildCategorySelector(context),
            SizedBox(height: context.spacing),
            _buildDateSelector(context),
            SizedBox(height: context.spacing),
            _buildNoteField(context),
            SizedBox(height: context.spacing * 2),
            _buildSaveButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: context.responsivePadding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAmountField(context),
                SizedBox(height: context.spacing),
                Row(
                  children: [
                    Expanded(child: _buildTypeSelector(context)),
                    SizedBox(width: context.spacing),
                    Expanded(child: _buildCategorySelector(context)),
                  ],
                ),
                SizedBox(height: context.spacing),
                Row(
                  children: [
                    Expanded(child: _buildDateSelector(context)),
                    SizedBox(width: context.spacing),
                    Expanded(child: Container()), // Empty space to balance
                  ],
                ),
                SizedBox(height: context.spacing),
                _buildNoteField(context),
                SizedBox(height: context.spacing * 2),
                _buildSaveButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: context.responsivePadding,
      child: Center(
        child: ConstrainedBox(
          constraints: ResponsiveHelper.responsiveConstraints(context),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAmountField(context),
                SizedBox(height: context.spacing),
                Row(
                  children: [
                    Expanded(child: _buildTypeSelector(context)),
                    SizedBox(width: context.spacing),
                    Expanded(child: _buildCategorySelector(context)),
                    SizedBox(width: context.spacing),
                    Expanded(child: _buildDateSelector(context)),
                  ],
                ),
                SizedBox(height: context.spacing),
                _buildNoteField(context),
                SizedBox(height: context.spacing * 2),
                Row(
                  children: [
                    Expanded(flex: 2, child: Container()),
                    Expanded(flex: 1, child: _buildSaveButton(context)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAmountField(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'Amount',
            type: ResponsiveTextType.body,
            style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey),
          ),
          SizedBox(height: context.spacing * 0.6),
          TextFormField(
            controller: controller.amountController,
            keyboardType: TextInputType.number,
            style: TextStyle(fontSize: context.headingFontSize * 0.8, fontWeight: FontWeight.bold),
            decoration: const InputDecoration(
              hintText: '\$0.00',
              border: InputBorder.none,
              hintStyle: TextStyle(color: Colors.grey),
            ),
            validator: controller.validateAmount,
          ),
        ],
      ),
    );
  }

  Widget _buildTypeSelector(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'Type',
            type: ResponsiveTextType.body,
            style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey),
          ),
          SizedBox(height: context.spacing * 0.9),
          Obx(
            () => ResponsiveLayout(
              mobile: Column(
                children: [
                  _buildTypeButton(context, 'Expense', 'expense', controller.selectedType == 'expense', Colors.red),
                  SizedBox(height: context.spacing * 0.5),
                  _buildTypeButton(context, 'Income', 'income', controller.selectedType == 'income', Colors.green),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildTypeButton(context, 'Expense', 'expense', controller.selectedType == 'expense', Colors.red),
                  ),
                  SizedBox(width: context.spacing * 0.9),
                  Expanded(
                    child: _buildTypeButton(context, 'Income', 'income', controller.selectedType == 'income', Colors.green),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeButton(BuildContext context, String label, String value, bool isSelected, Color color) {
    return GestureDetector(
      onTap: () => controller.setTransactionType(value),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: context.spacing * 0.75),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isSelected ? color : Colors.grey.withOpacity(0.3)),
        ),
        child: ResponsiveText(
          label,
          type: ResponsiveTextType.body,
          textAlign: TextAlign.center,
          style: TextStyle(color: isSelected ? Colors.white : Colors.grey[600], fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildCategorySelector(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'Category',
            type: ResponsiveTextType.body,
            style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey),
          ),
          SizedBox(height: context.spacing * 0.9),
          Obx(
            () => DropdownButtonFormField<String>(
              value: controller.selectedCategory.isNotEmpty ? controller.selectedCategory : null,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: context.spacing * 0.9, vertical: context.spacing * 0.75),
              ),
              hint: ResponsiveText('Select Category', type: ResponsiveTextType.body),
              items: controller.currentCategories.map((category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Row(
                    children: [
                      Icon(_getCategoryIcon(category), size: context.iconSize, color: Colors.grey[600]),
                      SizedBox(width: context.spacing * 0.6),
                      ResponsiveText(category, type: ResponsiveTextType.body),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  controller.setCategory(value);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'groceries':
        return Icons.shopping_cart;
      case 'transportation':
        return Icons.directions_car;
      case 'entertainment':
        return Icons.movie;
      case 'clothes':
        return Icons.shopping_bag;
      case 'healthcare':
        return Icons.medical_services;
      case 'education':
        return Icons.school;
      case 'subscription':
        return Icons.subscriptions;
      case 'salary':
        return Icons.work;
      case 'freelance':
        return Icons.laptop;
      case 'investment':
        return Icons.trending_up;
      case 'business':
        return Icons.business;
      case 'gift':
        return Icons.card_giftcard;
      default:
        return Icons.category;
    }
  }

  Widget _buildDateSelector(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'Date',
            type: ResponsiveTextType.body,
            style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey),
          ),
          SizedBox(height: context.spacing * 0.9),
          Obx(
            () => GestureDetector(
              onTap: () => controller.selectDate(Get.context!),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: context.spacing * 0.9, vertical: context.spacing * 0.75),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ResponsiveText(DateFormat('MMMM dd, yyyy').format(controller.selectedDate), type: ResponsiveTextType.body),
                    Icon(Icons.calendar_today, color: Colors.grey, size: context.iconSize),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteField(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'Note',
            type: ResponsiveTextType.body,
            style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey),
          ),
          SizedBox(height: context.spacing * 0.6),
          TextFormField(
            controller: controller.noteController,
            maxLines: context.isMobile
                ? 3
                : context.isResponsiveTablet
                ? 4
                : 5,
            style: TextStyle(fontSize: context.bodyFontSize),
            decoration: const InputDecoration(
              hintText: 'Enter note (optional)',
              border: InputBorder.none,
              hintStyle: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return ResponsiveButton(
      onPressed: controller.saveTransaction,
      child: ResponsiveText(
        'SAVE',
        type: ResponsiveTextType.body,
        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }
}
