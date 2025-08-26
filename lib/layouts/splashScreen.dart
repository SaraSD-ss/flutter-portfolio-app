import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:store2025/controller/auth/splash-controller.dart';

import '../wedgets/colors.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final SplashController splashController = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: c5,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/APP.jpg',
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 200.0), //
              child: CircularProgressIndicator(
                color: c1,
                strokeWidth: 4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
