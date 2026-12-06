import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'onboarding_screen.dart';

/// 1. شاشة البداية
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.navyDark, AppColors.navy, Color(0xFF0E5FB8)]),
        ),
        child: Stack(children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 120,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    colors: [AppColors.green, AppColors.greenDark]),
                borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(200)),
              ),
            ),
          ),
          Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const LogoMark(size: 120),
              const SizedBox(height: 24),
              const Text('فواتيري',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w900)),
              const Text('Fawateery',
                  style: TextStyle(
                      color: AppColors.green,
                      fontSize: 22,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 18),
              const Text('إدارة فواتيرك بكل سهولة',
                  style: TextStyle(color: Colors.white, fontSize: 15)),
              const SizedBox(height: 24),
              Row(mainAxisSize: MainAxisSize.min, children: [
                for (int i = 0; i < 3; i++)
                  Container(
                    margin: const EdgeInsets.all(3),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == 0
                            ? AppColors.green
                            : const Color(0x66FFFFFF)),
                  ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}
