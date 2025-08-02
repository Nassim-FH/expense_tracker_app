import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../routes/app_pages.dart';
import 'transaction_list_controller.dart';
import '../../utils/responsive_helper.dart';
import '../../widgets/responsive_widgets.dart';

class TransactionListScreen extends GetView<TransactionListController> {
  const TransactionListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: ResponsiveText(
          'TRANSACTIONS',
          type: ResponsiveTextType.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        toolbarHeight: ResponsiveHelper.appBarHeight(context),
      ),
      body: Column(
        children: [
          _buildFilterSection(context),
          _buildSummarySection(context),
          Expanded(child: _buildTransactionsList(context)),
        ],
      ),
      bottomNavigationBar: context.isMobile ? _buildBottomNavigationBar(context) : null,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppPages.ADD_TRANSACTION),
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white, size: context.iconSize),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildFilterSection(BuildContext context) {
    return Container(
      margin: context.responsiveMargin,
      padding: EdgeInsets.symmetric(horizontal: context.spacing * 0.3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Obx(() => ResponsiveLayout(
            mobile: Row(
              children: controller.filterOptions.map((filter) {
                final isSelected = controller.selectedFilter == filter;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.setFilter(filter),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: context.spacing * 0.75),
                      margin: EdgeInsets.all(context.spacing * 0.3),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ResponsiveText(
                        filter,
                        type: ResponsiveTextType.body,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: controller.filterOptions.map((filter) {
                  final isSelected = controller.selectedFilter == filter;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.setFilter(filter),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: context.spacing),
                        margin: EdgeInsets.all(context.spacing * 0.3),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.blue : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ResponsiveText(
                          filter,
                          type: ResponsiveTextType.body,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          )),
    );
  }

  Widget _buildSummarySection(BuildContext context) {
    return ResponsiveCard(
      margin: EdgeInsets.symmetric(horizontal: context.spacing),
      child: Obx(() => ResponsiveLayout(
            mobile: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ResponsiveText(
                  'Total ${controller.selectedFilter}',
                  type: ResponsiveTextType.body,
                  style: TextStyle(color: Colors.grey[600]),
                ),
                SizedBox(height: context.spacing * 0.3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ResponsiveText(
                      '\$${NumberFormat('#,##0.00').format(controller.getTotalAmount().abs())}',
                      type: ResponsiveTextType.heading,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: controller.getTotalAmount() >= 0 ? Colors.green : Colors.red,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.spacing * 0.75,
                        vertical: context.spacing * 0.4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ResponsiveText(
                        '${controller.getTransactionCount()} transactions',
                        type: ResponsiveTextType.small,
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ResponsiveText(
                        'Total ${controller.selectedFilter}',
                        type: ResponsiveTextType.body,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      SizedBox(height: context.spacing * 0.3),
                      ResponsiveText(
                        '\$${NumberFormat('#,##0.00').format(controller.getTotalAmount().abs())}',
                        type: ResponsiveTextType.heading,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: controller.getTotalAmount() >= 0 ? Colors.green : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.spacing,
                    vertical: context.spacing * 0.4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ResponsiveText(
                    '${controller.getTransactionCount()} transactions',
                    type: ResponsiveTextType.body,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }

  Widget _buildTransactionsList(BuildContext context) {
    return Obx(() {
      if (controller.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.transactions.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.receipt_long,
                size: context.isMobile ? 64 : context.isTablet ? 80 : 96,
                color: Colors.grey[400],
              ),
              SizedBox(height: context.spacing),
              ResponsiveText(
                'No transactions found',
                type: ResponsiveTextType.title,
                style: TextStyle(color: Colors.grey[600]),
              ),
              SizedBox(height: context.spacing * 0.5),
              ResponsiveText(
                'Start by adding your first transaction',
                type: ResponsiveTextType.body,
                style: TextStyle(color: Colors.grey[500]),
              ),
            ],
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: () async {
          controller.refreshTransactions();
        },
        child: ResponsiveLayout(
          mobile: _buildMobileTransactionList(context),
          tablet: _buildTabletTransactionList(context),
          desktop: _buildDesktopTransactionList(context),
          child: _buildMobileTransactionList(context),
        ),
      );
    });
  }

  Widget _buildMobileTransactionList(BuildContext context) {
    return ListView.builder(
      padding: context.responsivePadding,
      itemCount: controller.transactions.length,
      itemBuilder: (context, index) {
        final transaction = controller.transactions[index];
        return _buildTransactionCard(context, transaction);
      },
    );
  }

  Widget _buildTabletTransactionList(BuildContext context) {
    return ListView.builder(
      padding: context.responsivePadding,
      itemCount: controller.transactions.length,
      itemBuilder: (context, index) {
        final transaction = controller.transactions[index];
        return _buildTransactionCard(context, transaction, isExpanded: true);
      },
    );
  }

  Widget _buildDesktopTransactionList(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: ResponsiveHelper.responsiveConstraints(context),
        child: ListView.builder(
          padding: context.responsivePadding,
          itemCount: controller.transactions.length,
          itemBuilder: (context, index) {
            final transaction = controller.transactions[index];
            return _buildTransactionCard(context, transaction, isExpanded: true);
          },
        ),
      ),
    );
  }

  Widget _buildTransactionCard(BuildContext context, transaction, {bool isExpanded = false}) {
    IconData icon;
    Color iconColor;
    
    switch (transaction.category.toLowerCase()) {
      case 'groceries':
        icon = Icons.shopping_cart;
        iconColor = Colors.orange;
        break;
      case 'transportation':
        icon = Icons.directions_car;
        iconColor = Colors.blue;
        break;
      case 'entertainment':
        icon = Icons.movie;
        iconColor = Colors.purple;
        break;
      case 'clothes':
        icon = Icons.shopping_bag;
        iconColor = Colors.pink;
        break;
      case 'healthcare':
        icon = Icons.medical_services;
        iconColor = Colors.red;
        break;
      case 'education':
        icon = Icons.school;
        iconColor = Colors.indigo;
        break;
      case 'subscription':
        icon = Icons.subscriptions;
        iconColor = Colors.green;
        break;
      case 'salary':
        icon = Icons.work;
        iconColor = Colors.green;
        break;
      case 'freelance':
        icon = Icons.laptop;
        iconColor = Colors.teal;
        break;
      case 'investment':
        icon = Icons.trending_up;
        iconColor = Colors.green;
        break;
      case 'business':
        icon = Icons.business;
        iconColor = Colors.brown;
        break;
      case 'gift':
        icon = Icons.card_giftcard;
        iconColor = Colors.red;
        break;
      default:
        icon = Icons.account_balance_wallet;
        iconColor = Colors.grey;
    }

    return ResponsiveCard(
      margin: EdgeInsets.only(bottom: context.spacing * 0.75),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(context.spacing * 0.75),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: context.iconSize),
          ),
          SizedBox(width: context.spacing),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ResponsiveText(
                  transaction.category,
                  type: ResponsiveTextType.body,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                SizedBox(height: context.spacing * 0.25),
                if (transaction.note.isNotEmpty && isExpanded)
                  ResponsiveText(
                    transaction.note,
                    type: ResponsiveTextType.small,
                    style: TextStyle(color: Colors.grey[600]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ResponsiveText(
                  DateFormat('MMM dd, yyyy ${isExpanded ? '• HH:mm' : ''}').format(transaction.date),
                  type: ResponsiveTextType.small,
                  style: TextStyle(color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ResponsiveText(
                '${transaction.type == 'expense' ? '-' : '+'}\$${NumberFormat('#,##0.00').format(transaction.amount)}',
                type: ResponsiveTextType.body,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: transaction.type == 'expense' ? Colors.red : Colors.green,
                ),
              ),
              SizedBox(height: context.spacing * 0.25),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.spacing * 0.5,
                  vertical: context.spacing * 0.15,
                ),
                decoration: BoxDecoration(
                  color: transaction.type == 'expense' 
                      ? Colors.red.withOpacity(0.1) 
                      : Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ResponsiveText(
                  transaction.type.toUpperCase(),
                  type: ResponsiveTextType.small,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: transaction.type == 'expense' ? Colors.red : Colors.green,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: context.spacing * 0.5),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') {
                _showDeleteConfirmation(context, transaction);
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem<String>(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red, size: 18),
                    SizedBox(width: 8),
                    Text('Delete'),
                  ],
                ),
              ),
            ],
            child: Icon(
              Icons.more_vert,
              color: Colors.grey[400],
              size: context.iconSize * 0.8,
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, transaction) {
    Get.dialog(
      AlertDialog(
        title: ResponsiveText(
          'Delete Transaction',
          type: ResponsiveTextType.title,
        ),
        content: ResponsiveText(
          'Are you sure you want to delete this ${transaction.type}?',
          type: ResponsiveTextType.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: ResponsiveText(
              'Cancel',
              type: ResponsiveTextType.body,
            ),
          ),
          TextButton(
            onPressed: () {
              controller.deleteTransaction(transaction.id);
              Get.back();
            },
            child: ResponsiveText(
              'Delete',
              type: ResponsiveTextType.body,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      height: context.isMobile ? 60 : 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ResponsiveIconButton(
            icon: Icons.dashboard,
            onPressed: () => Get.toNamed(AppPages.DASHBOARD),
          ),
          ResponsiveIconButton(
            icon: Icons.access_time,
            onPressed: () {},
            color: Colors.blue,
          ),
          const SizedBox(width: 40), // Space for FAB
          ResponsiveIconButton(
            icon: Icons.bar_chart,
            onPressed: () => Get.toNamed(AppPages.ANALYTICS),
          ),
          ResponsiveIconButton(
            icon: Icons.person,
            onPressed: () => Get.toNamed(AppPages.PROFILE),
          ),
        ],
      ),
    );
  }
}
