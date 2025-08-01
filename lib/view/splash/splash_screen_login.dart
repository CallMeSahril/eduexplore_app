import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/view/dashboard/dashboard_screen.dart';
import 'package:eduexplore_app/view/mulai/mulai_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreenLogin extends StatelessWidget {
  const SplashScreenLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    Future.delayed(const Duration(seconds: 2), () {
      Get.offAll(BackgroundPage(child: DashboardScreen()));
    });
    return BackgroundPage(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(height: 0), // Spacer at top
          Center(
            child: Column(
              children: [
                Image.asset(
                  'assets/img/logo_with_test.png',
                  width: size.width * 0.5,
                ),
              ],
            ),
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
