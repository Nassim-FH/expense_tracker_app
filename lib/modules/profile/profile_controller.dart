import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final _userName = 'John Doe'.obs;
  final _userEmail = 'john.doe@example.com'.obs;
  final _profileImage = ''.obs;
  final _isDarkMode = false.obs;
  final _isNotificationsEnabled = true.obs;

  // Getters
  String get userName => _userName.value;
  String get userEmail => _userEmail.value;
  String get profileImage => _profileImage.value;
  bool get isDarkMode => _isDarkMode.value;
  bool get isNotificationsEnabled => _isNotificationsEnabled.value;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  void loadUserProfile() {
    // Simulate loading user data
    // In a real app, this would load from secure storage or API
  }

  void updateUserName(String name) {
    _userName.value = name;
    // Save to storage
  }

  void updateUserEmail(String email) {
    _userEmail.value = email;
    // Save to storage
  }

  void toggleDarkMode(bool value) {
    _isDarkMode.value = value;
    // Save preference and update theme
  }

  void toggleNotifications(bool value) {
    _isNotificationsEnabled.value = value;
    // Save preference
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              // Clear user data and navigate to login
              Get.back();
              Get.snackbar(
                'Success',
                'Logged out successfully',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void showEditProfileDialog() {
    final nameController = TextEditingController(text: _userName.value);
    final emailController = TextEditingController(text: _userEmail.value);

    Get.dialog(
      AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              updateUserName(nameController.text);
              updateUserEmail(emailController.text);
              Get.back();
              Get.snackbar(
                'Success',
                'Profile updated successfully',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
