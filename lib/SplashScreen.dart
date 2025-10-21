import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Auth/OnBoarding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Wait 2.5 seconds then go to HomePage
    Future.delayed(const Duration(milliseconds: 2500), () {
      // Navigator.of(context).pushReplacement(
      //   MaterialPageRoute(builder: (_) => const HomePage()),
      // );
      Get.off(() => const HomePage());
    });
  }

  @override
  Widget build(BuildContext context) {
    // Full screen background color and centered SVG
    return Scaffold(
      body: SvgPicture.asset(
        'assets/splash.svg',
        fit: BoxFit.cover, // <-- fills the whole screen
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}
