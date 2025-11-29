import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  bool validateEmail(String email) {
    // simple validation
    return RegExp(r"^[\w\.-]+@[\w\.-]+\.\w+$").hasMatch(email);
  }

  String? validatePassword(String pass) {
    if (pass.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final pass = passwordController.text;

    if (!validateEmail(email)) {
      Get.snackbar(
        'Validation',
        'Enter a valid email',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    final passError = validatePassword(pass);
    if (passError != null) {
      Get.snackbar(
        'Validation',
        passError,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // fake loading to simulate auth process
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 800));
    isLoading.value = false;

    // On success navigate to home
    Get.offNamed('/home');
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
