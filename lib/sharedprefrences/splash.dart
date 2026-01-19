import 'package:flutter/material.dart';
import 'package:flutter_app/sharedprefrences/splash_controller.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController(), permanent: false);
    return Scaffold(
      backgroundColor: Colors.lightGreen,
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.smart_display_rounded, size: 80, color: Colors.white),
          ],
        ),
      ),
    );
  }
}


// Important GetX rules you’re now following
// UI → Stateless
// Logic → Controller
// Navigation → Controller
// No async calls in build()