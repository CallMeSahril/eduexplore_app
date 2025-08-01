import 'package:eduexplore_app/view/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MulaiScreen extends StatelessWidget {
  const MulaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Positioned(
          bottom: 0,
          child: Image.asset(
            'assets/img/ornamen_bawah.png',
            width: size.width,
            fit: BoxFit.contain,
          ),
        ),
        Container(
          width: double.infinity,
          height: double.infinity,

          child: Column(
            children: [
              const SizedBox(height: 10),

              // Logo EduExplore
              Image.asset('assets/img/logo_text.png', width: size.width * 0.5),

              const SizedBox(height: 20),

              // Gambar anak-anak
              Image.asset(
                'assets/img/masdanmbok.png',
                height: size.width * 0.5,
              ),

              const SizedBox(height: 30),

              // Tombol MULAI
              ElevatedButton(
                onPressed: () {
                  // TODO: Navigasi ke screen berikutnya
                  Get.offAll(LoginScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF914D),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 6,
                ),
                child: const Text(
                  'Mulai',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              const Spacer(),

              // Ornamen bawah
            ],
          ),
        ),
      ],
    );
  }
}
