import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> login() async {

    if (emailController.text.isEmpty ||
        passwordController.text.isEmpty) {

      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    isLoading = true;
    update();

    try {
      await Future.delayed(const Duration(seconds: 2));

      Get.snackbar("Success", "Login Successful");
      // Navigate to Home
      // Get.offAllNamed(AppRoutes.home);

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
