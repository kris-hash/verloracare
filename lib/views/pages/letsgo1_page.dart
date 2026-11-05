import 'dart:ui';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:verlora_care/views/pages/letsgo2_page.dart';

class Letsgo1Page extends StatefulWidget {
  const Letsgo1Page({super.key});

  @override
  State<Letsgo1Page> createState() => _Letsgo1PageState();
}

class _Letsgo1PageState extends State<Letsgo1Page> {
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
                const Padding(
                  padding: EdgeInsets.only(top: 80),
                  child: Image(
                    image: AssetImage('images/girl3.png'),
                    width: 400,
                    height: 440,
                    fit: BoxFit.contain,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 45,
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
              offset: const Offset(0, -10),
              child: Container(
                color: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Let's understand\nYour skin.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: darkGreenText,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "Answer few quick question so",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: darkGreenText,
                        ),
                      ),
                      Text(
                        "we can mole your Experience to be",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: darkGreenText,
                        ),
                      ),
                      Text(
                        "more personalized",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: darkGreenText,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '01/04',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: darkGreenText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return const Letsgo2Page();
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
                          child: const Text(
                            "Let's Go",
                            style: TextStyle(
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
