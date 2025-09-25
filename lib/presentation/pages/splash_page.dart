import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:machine_test_ociuz/presentation/routes/app_pages.dart';
import 'package:machine_test_ociuz/presentation/themes/app_assets.dart';
import 'package:machine_test_ociuz/presentation/themes/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      context.go(AppPages.loginpage);
    });
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.red,
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(seconds: 1),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Transform.scale(
                  scale: value,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: h * 0.2,
                        width: w * 0.8,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(AppAssets.splash),
                          ),
                        ),
                      ),
                      SizedBox(height: h * 0.02),
                      Text(
                        "Shopy",
                        style: GoogleFonts.poppins(
                          fontSize: w * 0.07,
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                       SizedBox(height: h * 0.01),
                       Text(
                        "E Commerce App",
                        style: GoogleFonts.poppins(
                          fontSize: w * 0.04,
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
