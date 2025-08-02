import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'dashboard_controller.dart';
import '../../routes/app_pages.dart';
import '../../utils/responsive_helper.dart';
import '../../widgets/responsive_widgets.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: _buildResponsiveAppBar(context),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return ResponsiveLayout(
          mobile: _buildMobileLayout(context),
          tablet: _buildTabletLayout(context),
          desktop: _buildDesktopLayout(context),
          child: _buildMobileLayout(context),
        );
      }),
      bottomNavigationBar: context.isMobile ? _buildBottomNavigationBar(context) : null,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppPages.ADD_TRANSACTION),
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white, size: context.iconSize),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  PreferredSizeWidget _buildResponsiveAppBar(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue,
            radius: context.isMobile ? 18 : 22,
            child: Icon(
              Icons.person, 
              color: Colors.white,
              size: context.isMobile ? 18 : 22,
            ),
          ),
          SizedBox(width: context.spacing * 0.6),
          ResponsiveText(
            'SMART BUDGET', 
            type: ResponsiveTextType.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      elevation: 0,
      foregroundColor: Colors.black,
      toolbarHeight: ResponsiveHelper.appBarHeight(context),
      actions: context.isDesktop ? [
        ResponsiveIconButton(
          icon: Icons.refresh,
          onPressed: controller.refreshData,
          color: Colors.grey[600],
        ),
        ResponsiveIconButton(
          icon: Icons.notifications_outlined,
          onPressed: () {},
          color: Colors.grey[600],
        ),
        SizedBox(width: context.spacing),
      ] : null,
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        controller.refreshData();
      },
      child: SingleChildScrollView(
        padding: context.responsivePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBalanceCard(context),
            SizedBox(height: context.spacing),
            _buildRecentTransactionsChart(context),
            SizedBox(height: context.spacing),
            _buildRecentTransactionsList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        controller.refreshData();
      },
      child: SingleChildScrollView(
        padding: context.responsivePadding,
        child: Column(
          children: [
            _buildBalanceCard(context),
            SizedBox(height: context.spacing),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: _buildRecentTransactionsChart(context),
                ),
                SizedBox(width: context.spacing),
                Expanded(
                  flex: 1,
                  child: _buildRecentTransactionsList(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      children: [
        // Side navigation for desktop
        if (context.isDesktop) _buildSideNavigation(context),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              controller.refreshData();
            },
            child: SingleChildScrollView(
              padding: context.responsivePadding,
              child: Center(
                child: ConstrainedBox(
                  constraints: ResponsiveHelper.responsiveConstraints(context),
                  child: Column(
                    children: [
                      _buildBalanceCard(context),
                      SizedBox(height: context.spacing),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 2,
                            child: _buildRecentTransactionsChart(context),
                          ),
                          SizedBox(width: context.spacing),
                          Expanded(
                            flex: 3,
                            child: _buildRecentTransactionsList(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSideNavigation(BuildContext context) {
    return Container(
      width: 240,
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(height: context.spacing * 2),
          _buildSideNavItem(context, Icons.dashboard, 'Dashboard', true, () {}),
          _buildSideNavItem(context, Icons.access_time, 'Transactions', false, () => Get.toNamed(AppPages.TRANSACTION_LIST)),
          _buildSideNavItem(context, Icons.bar_chart, 'Analytics', false, () => Get.toNamed(AppPages.ANALYTICS)),
          _buildSideNavItem(context, Icons.person, 'Profile', false, () => Get.toNamed(AppPages.PROFILE)),
          const Spacer(),
          Padding(
            padding: EdgeInsets.all(context.spacing),
            child: ResponsiveButton(
              onPressed: () => Get.toNamed(AppPages.ADD_TRANSACTION),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: context.iconSize * 0.8),
                  SizedBox(width: context.spacing * 0.5),
                  const ResponsiveText('Add Transaction', type: ResponsiveTextType.body),
                ],
              ),
            ),
          ),
          SizedBox(height: context.spacing * 2),
        ],
      ),
    );
  }

  Widget _buildSideNavItem(BuildContext context, IconData icon, String title, bool isActive, VoidCallback onTap) {
    return ListTile(
      leading: Icon(
        icon,
        color: isActive ? Colors.blue : Colors.grey[600],
        size: context.iconSize,
      ),
      title: ResponsiveText(
        title,
        type: ResponsiveTextType.body,
        style: TextStyle(
          color: isActive ? Colors.blue : Colors.grey[600],
          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isActive,
      selectedTileColor: Colors.blue.withOpacity(0.1),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(
        horizontal: context.spacing,
        vertical: context.spacing * 0.3,
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'Total Balance',
            type: ResponsiveTextType.body,
            style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: context.spacing * 0.5),
          ResponsiveText(
            '\$${NumberFormat('#,##0.00').format(controller.totalBalance)}',
            type: ResponsiveTextType.heading,
            style: const TextStyle(color: Colors.black),
          ),
          SizedBox(height: context.spacing),
          ResponsiveLayout(
            mobile: Column(
              children: [
                _buildIncomeExpenseItem(context, Icons.arrow_downward, Colors.green, 'Income', controller.totalIncome),
                SizedBox(height: context.spacing * 0.5),
                _buildIncomeExpenseItem(context, Icons.arrow_upward, Colors.red, 'Expenses', controller.totalExpenses),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildIncomeExpenseItem(context, Icons.arrow_downward, Colors.green, 'Income', controller.totalIncome),
                ),
                SizedBox(width: context.spacing),
                Expanded(
                  child: _buildIncomeExpenseItem(context, Icons.arrow_upward, Colors.red, 'Expenses', controller.totalExpenses),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomeExpenseItem(BuildContext context, IconData icon, Color color, String label, double amount) {
  Widget _buildIncomeExpenseItem(BuildContext context, IconData icon, Color color, String label, double amount) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(context.spacing * 0.5),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: context.iconSize * 0.8),
        ),
        SizedBox(width: context.spacing * 0.5),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ResponsiveText(
                label,
                type: ResponsiveTextType.small,
                style: const TextStyle(color: Colors.grey),
              ),
              ResponsiveText(
                '\$${NumberFormat('#,##0.00').format(amount)}',
                type: ResponsiveTextType.body,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecentTransactionsChart(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'Recent Transactions',
            type: ResponsiveTextType.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: context.spacing),
          // Responsive pie chart
          SizedBox(
            height: context.isMobile ? 150 : context.isTablet ? 180 : 200,
            child: Center(
              child: Container(
                width: ResponsiveHelper.chartSize(context),
                height: ResponsiveHelper.chartSize(context),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [Colors.blue, Colors.green, Colors.red, Colors.orange],
                  ),
                ),
                child: Container(
                  margin: EdgeInsets.all(context.spacing),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: context.spacing),
          _buildCategoryLegend(context),
        ],
      ),
    );
  }

  Widget _buildCategoryLegend(BuildContext context) {
    final categoryData = controller.getCategoryData();
    return Column(
      children: categoryData.entries.map((entry) {
        Color color = _getCategoryColor(entry.key);
        return Padding(
          padding: EdgeInsets.symmetric(vertical: context.spacing * 0.25),
          child: Row(
            children: [
              Container(
                width: context.isMobile ? 12 : 14,
                height: context.isMobile ? 12 : 14,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: context.spacing * 0.5),
              Expanded(
                child: ResponsiveText(
                  entry.key,
                  type: ResponsiveTextType.body,
                ),
              ),
              ResponsiveText(
                '\$${NumberFormat('#,##0.00').format(entry.value)}',
                type: ResponsiveTextType.body,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'groceries':
        return Colors.red;
      case 'subscription':
        return Colors.green;
      case 'clothes':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  Widget _buildRecentTransactionsList(BuildContext context) {
    final recentTransactions = controller.transactions.take(3).toList();

    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ResponsiveText(
                'Recent Transactions',
                type: ResponsiveTextType.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () => Get.toNamed(AppPages.TRANSACTION_LIST),
                child: ResponsiveText(
                  'See All',
                  type: ResponsiveTextType.body,
                  style: const TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
          SizedBox(height: context.spacing * 0.5),
          ...recentTransactions.map((transaction) {
            return _buildTransactionItem(context, transaction);
          }),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(BuildContext context, transaction) {
    IconData icon;
    Color iconColor;

    switch (transaction.category.toLowerCase()) {
      case 'groceries':
        icon = Icons.shopping_cart;
        iconColor = Colors.red;
        break;
      case 'subscription':
        icon = Icons.subscriptions;
        iconColor = Colors.green;
        break;
      case 'clothes':
        icon = Icons.shopping_bag;
        iconColor = Colors.blue;
        break;
      default:
        icon = Icons.account_balance_wallet;
        iconColor = Colors.orange;
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing * 0.5),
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
          SizedBox(width: context.spacing * 0.75),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ResponsiveText(
                  transaction.category,
                  type: ResponsiveTextType.body,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                ResponsiveText(
                  DateFormat('MMM dd').format(transaction.date),
                  type: ResponsiveTextType.small,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          ResponsiveText(
            '${transaction.type == 'expense' ? '-' : '+'}\$${NumberFormat('#,##0.00').format(transaction.amount)}',
            type: ResponsiveTextType.body,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: transaction.type == 'expense' ? Colors.red : Colors.green,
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
            onPressed: () {},
            color: Colors.blue,
          ),
          ResponsiveIconButton(
            icon: Icons.access_time,
            onPressed: () => Get.toNamed(AppPages.TRANSACTION_LIST),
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
