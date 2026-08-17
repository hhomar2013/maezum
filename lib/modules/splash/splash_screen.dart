import 'dart:async';
import 'package:flutter/material.dart';
import 'package:maezum/shared/util/size_config.dart';

class CustomSplashScreen extends StatefulWidget {
  final Widget nextWidget; // الـ Widget اللي المفروض يفتح بعد الـ Splash

  const CustomSplashScreen({super.key, required this.nextWidget});

  @override
  State<CustomSplashScreen> createState() => _CustomSplashScreenState();
}

class _CustomSplashScreenState extends State<CustomSplashScreen> {
  @override
  void initState() {
    super.initState();
    // ننتظر 3 ثواني عشان الـ GIF يتحرك وبعدين نروح للي بعده
    Timer(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => widget.nextWidget),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEB9414), // اللون البرتقالي بتاعك
      body: Center(
        child: Image.asset(
          'asset/images/main-logo.gif', // مسار الـ GIF بتاعك
          width: SizeConfig.defaultSize! * 4,
        ),
      ),
    );
  }
}
