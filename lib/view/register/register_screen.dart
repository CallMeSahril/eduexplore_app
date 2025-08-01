import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/view/register/register_controller.dart';
import 'package:eduexplore_app/view/widget/input/input_text_field_with_label.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final controller = Get.put(RegisterController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BackgroundPage(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/img/bg_register.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 40.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                Image.asset('assets/img/logo.png', height: 80),
                const SizedBox(height: 12),
                Text(
                  'EDUEXPLORE',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 40),

                // Nama Pengguna
                InputTextFieldWithLabel(
                  icon: Icons.person_outline,
                  label: 'Nama Pengguna',
                  controller: controller.nameController,
                ),
                const SizedBox(height: 16),

                // Email
                InputTextFieldWithLabel(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  controller: controller.emailController,
                ),
                const SizedBox(height: 16),

                // Password
                InputTextFieldWithLabel(
                  icon: Icons.lock_outline,
                  label: 'Password',
                  controller: controller.passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 20),

                // Dropdown kelas
                Obx(() {
                  final listKelas = controller.kelasController.listKelas;
                  final isLoadingKelas =
                      controller.kelasController.isLoading.value;

                  return isLoadingKelas
                      ? const LinearProgressIndicator()
                      : DropdownButtonFormField<int>(
                        value: controller.selectedKelasId.value,
                        decoration: InputDecoration(
                          labelText: 'Pilih Kelas',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items:
                            listKelas.map<DropdownMenuItem<int>>((kelas) {
                              return DropdownMenuItem<int>(
                                value: kelas['id'],
                                child: Text(kelas['nama_kelas']),
                              );
                            }).toList(),
                        onChanged: (value) {
                          controller.selectedKelasId.value = value;
                        },
                      );
                }),

                const SizedBox(height: 24),

                // Tombol Daftar
                Obx(
                  () => SizedBox(
                    width: size.width,
                    height: 50,
                    child: ElevatedButton(
                      onPressed:
                          controller.isLoading.value
                              ? null
                              : controller.handleRegister,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 6,
                      ),
                      child:
                          controller.isLoading.value
                              ? const CircularProgressIndicator()
                              : Text(
                                'Daftar',
                                style: GoogleFonts.poppins(
                                  color: Colors.blue.shade700,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                    ),
                  ),
                ),

                // const SizedBox(height: 30),
                // Text(
                //   'atau daftar dengan',
                //   style: GoogleFonts.poppins(color: Colors.white70),
                // ),
                // const SizedBox(height: 16),

                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     _buildLoginOption('assets/img/Apple.png'),
                //     const SizedBox(width: 16),
                //     _buildLoginOption('assets/img/Google.png'),
                //   ],
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginOption(String assetPath) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 48,
        height: 48,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset(assetPath),
      ),
    );
  }
}
