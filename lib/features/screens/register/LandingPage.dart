import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah/features/screens/register/LoginPage.dart';



class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<StatefulWidget> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  double _opacity = 1.0; // Initial opacity

  static const int visibleDelay = 2000;  // 2 seconds
  static const int fadeDuration = 1000; // 1 second

  @override
  void initState() {
    super.initState();

    Timer(const Duration(milliseconds: visibleDelay), () {
      setState(() => _opacity = 0.0);

      Timer(const Duration(milliseconds: fadeDuration), () {
        Get.off(() => LoginPage());
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              duration: const Duration(milliseconds: 800), // same fade duration
              opacity: _opacity,
              child: Text(
                'عبادة',
                style: GoogleFonts.almarai(
                  textStyle: const TextStyle(
                    fontSize: 80,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            /**AnimatedOpacity(
              opacity: _opacity,
              duration: const Duration(milliseconds: 800),
              child: Text(
                'رفيقك اليومي للحفاظ على توازنك الروحي واستمراريتك في العبادة',
                style: GoogleFonts.almarai(
                  textStyle: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                textAlign: TextAlign.center,
              ),
            ), **/
          ],
        ),
      ),
    );
  }
}
