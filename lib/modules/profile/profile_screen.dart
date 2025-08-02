import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/responsive_helper.dart';
import '../../widgets/responsive_widgets.dart';
import 'profile_controller.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: ResponsiveText(
          'Profile',
          type: ResponsiveTextType.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        toolbarHeight: ResponsiveHelper.appBarHeight(context),
      ),
      body: ResponsiveLayout(
        mobile: _buildMobileLayout(context),
        tablet: _buildTabletLayout(context),
        desktop: _buildDesktopLayout(context),
        child: _buildMobileLayout(context),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: context.responsivePadding,
      child: Column(
        children: [
          _buildProfileHeader(context),
          SizedBox(height: context.spacing),
          _buildSettingsSection(context),
          SizedBox(height: context.spacing),
          _buildAboutSection(context),
        ],
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: context.responsivePadding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            children: [
              _buildProfileHeader(context),
              SizedBox(height: context.spacing),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildSettingsSection(context)),
                  SizedBox(width: context.spacing),
                  Expanded(child: _buildAboutSection(context)),
                ],
              ),
            ],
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 1, child: _buildProfileHeader(context)),
              SizedBox(width: context.spacing * 2),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    _buildSettingsSection(context),
                    SizedBox(height: context.spacing),
                    _buildAboutSection(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        children: [
          CircleAvatar(
            radius: context.isMobile
                ? 50
                : context.isResponsiveTablet
                ? 60
                : 70,
            backgroundColor: Colors.blue,
            child: Obx(
              () => controller.profileImage.isEmpty
                  ? Icon(
                      Icons.person,
                      size: context.isMobile
                          ? 50
                          : context.isResponsiveTablet
                          ? 60
                          : 70,
                      color: Colors.white,
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(
                        context.isMobile
                            ? 50
                            : context.isResponsiveTablet
                            ? 60
                            : 70,
                      ),
                      child: Image.network(
                        controller.profileImage,
                        width: context.isMobile
                            ? 100
                            : context.isResponsiveTablet
                            ? 120
                            : 140,
                        height: context.isMobile
                            ? 100
                            : context.isResponsiveTablet
                            ? 120
                            : 140,
                        fit: BoxFit.cover,
                      ),
                    ),
            ),
          ),
          SizedBox(height: context.spacing),
          Obx(
            () => ResponsiveText(
              controller.userName,
              type: ResponsiveTextType.heading,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: context.spacing * 0.3),
          Obx(
            () => ResponsiveText(
              controller.userEmail,
              type: ResponsiveTextType.body,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          SizedBox(height: context.spacing),
          ResponsiveButton(
            onPressed: controller.showEditProfileDialog,
            width: context.isMobile ? double.infinity : 200,
            child: ResponsiveText(
              'Edit Profile',
              type: ResponsiveTextType.body,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'Settings',
            type: ResponsiveTextType.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: context.spacing),
          _buildSettingItem(
            context,
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            isSwitch: true,
            switchValue: controller.isDarkMode,
            onSwitchChanged: controller.toggleDarkMode,
          ),
          _buildDivider(context),
          _buildSettingItem(
            context,
            icon: Icons.notifications,
            title: 'Notifications',
            isSwitch: true,
            switchValue: controller.isNotificationsEnabled,
            onSwitchChanged: controller.toggleNotifications,
          ),
          _buildDivider(context),
          _buildSettingItem(
            context,
            icon: Icons.security,
            title: 'Security',
            onTap: () {
              Get.snackbar('Info', 'Security settings coming soon', snackPosition: SnackPosition.BOTTOM);
            },
          ),
          _buildDivider(context),
          _buildSettingItem(
            context,
            icon: Icons.backup,
            title: 'Backup & Sync',
            onTap: () {
              Get.snackbar('Info', 'Backup settings coming soon', snackPosition: SnackPosition.BOTTOM);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return ResponsiveCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            'About',
            type: ResponsiveTextType.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: context.spacing),
          _buildSettingItem(
            context,
            icon: Icons.help,
            title: 'Help & Support',
            onTap: () {
              Get.snackbar('Info', 'Help center coming soon', snackPosition: SnackPosition.BOTTOM);
            },
          ),
          _buildDivider(context),
          _buildSettingItem(
            context,
            icon: Icons.star,
            title: 'Rate App',
            onTap: () {
              Get.snackbar(
                'Thank you!',
                'Thanks for rating our app',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            },
          ),
          _buildDivider(context),
          _buildSettingItem(
            context,
            icon: Icons.info,
            title: 'About App',
            subtitle: 'Version 1.0.0',
            onTap: () {
              Get.dialog(
                AlertDialog(
                  title: ResponsiveText('Smart Budget', type: ResponsiveTextType.title),
                  content: ResponsiveText(
                    'A simple expense tracker app built with Flutter and GetX.\n\nVersion: 1.0.0\nDeveloper: Nassim FH',
                    type: ResponsiveTextType.body,
                  ),
                  actions: [TextButton(onPressed: () => Get.back(), child: const Text('OK'))],
                ),
              );
            },
          ),
          _buildDivider(context),
          _buildSettingItem(context, icon: Icons.logout, title: 'Logout', titleColor: Colors.red, onTap: controller.logout),
        ],
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    Color? titleColor,
    bool isSwitch = false,
    bool switchValue = false,
    Function(bool)? onSwitchChanged,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: isSwitch ? null : onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.spacing * 0.5),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(context.spacing * 0.5),
              decoration: BoxDecoration(color: Colors.grey.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: titleColor ?? Colors.grey[600], size: context.iconSize),
            ),
            SizedBox(width: context.spacing),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ResponsiveText(
                    title,
                    type: ResponsiveTextType.body,
                    style: TextStyle(fontWeight: FontWeight.w500, color: titleColor),
                  ),
                  if (subtitle != null)
                    ResponsiveText(
                      subtitle,
                      type: ResponsiveTextType.small,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                ],
              ),
            ),
            if (isSwitch)
              Obx(() => Switch(value: switchValue, onChanged: onSwitchChanged, activeColor: Colors.blue))
            else
              Icon(Icons.arrow_forward_ios, size: context.iconSize * 0.8, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Divider(color: Colors.grey[200], height: 1);
  }
}
