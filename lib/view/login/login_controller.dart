import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/view/dashboard/dashboard_screen.dart';
import 'package:eduexplore_app/view/splash/splash_screen_login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/auth_controller.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var isPasswordVisible = false.obs;

  final authController = Get.put(AuthController());
  final isLoading = false.obs;

  void handleLogin() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Gagal',
        'Email dan password wajib diisi!',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    final result = await authController.loginUser(
      email: email,
      password: password,
    );

    isLoading.value = false;

    if (result['success']) {
      Get.snackbar('Sukses', "Berhasil Login");
      Get.off(SplashScreenLogin());
      // Arahkan ke dashboard, misal: Get.offAllNamed('/dashboard');
    } else {
      Get.snackbar('Gagal', result['message']);
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
