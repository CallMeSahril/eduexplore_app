import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/view/mulai/mulai_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAll(BackgroundPage(child: MulaiScreen()));
    });
    return BackgroundPage(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(height: 0), // Spacer at top
          Center(
            child: Image.asset('assets/img/logo.png', width: size.width * 0.5),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset('assets/img/bottom.png'),
          ),
        ],
      ),
    );
  }
}
