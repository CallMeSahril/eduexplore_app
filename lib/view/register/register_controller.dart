import 'package:eduexplore_app/controller/auth_controller.dart';
import 'package:eduexplore_app/controller/kelas_controller.dart';
import 'package:eduexplore_app/view/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final authController = Get.put(AuthController());
  final kelasController = Get.put(KelasController());

  final selectedKelasId = RxnInt();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    kelasController.loadKelas(); // Panggil data kelas saat inisialisasi
  }

  void handleRegister() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final kelasId = selectedKelasId.value;

    if (name.isEmpty || email.isEmpty || password.isEmpty || kelasId == null) {
      Get.snackbar(
        'Gagal',
        'Semua field wajib diisi!',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    final result = await authController.registerUser(
      name: name,
      email: email,
      password: password,
      kelasId: kelasId,
    );
    isLoading.value = false;

    if (result['success']) {
      Get.off(LoginScreen());
    } else {
      Get.snackbar('Gagal', result['message']);
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
