import 'dart:ui';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:verlora_care/views/pages/getstarted2_page.dart';

class Getstarted1Page extends StatelessWidget {
  const Getstarted1Page({super.key});

  @override
  Widget build(BuildContext context) {
    const Color themeBgColor = Color(0xFFE7FBE8);
    const Color darkGreenText = Color(0xFF0F3823);

    return Scaffold(
      backgroundColor: themeBgColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 110),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 1.0, end: 0.0),
                    duration: const Duration(seconds: 30),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) {
                      return Transform.translate(
                        offset: Offset(value * 150, 0),
                        child: child,
                      );
                    },
                    child: const Image(
                      image: AssetImage('images/girl image.png'),
                      width: 400,
                      height: 440,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Linear Gradient Backdrop Blur Mask
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 65,
                  child: ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              themeBgColor.withValues(alpha: 0.0),
                              themeBgColor.withValues(alpha: 0.1),
                              themeBgColor.withValues(alpha: 0.5),
                              themeBgColor,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Transform.translate(
              offset: const Offset(0, 0),
              child: Container(
                color: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Meet your skin\ndifferently.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: darkGreenText,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Get personalized routine for your\nSkin and build a routine designed\njust for your needs.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: darkGreenText,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: darkGreenText,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: darkGreenText.withValues(alpha: 0.3),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return Getstarted2Page();
                                },
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkGreenText,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            "Get started",
                            style: GoogleFonts.inclusiveSans(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
