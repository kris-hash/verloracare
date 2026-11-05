import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HelpandsupportPages extends StatefulWidget {
  const HelpandsupportPages({super.key});

  @override
  State<HelpandsupportPages> createState() => _HelpandsupportPagesState();
}

class _HelpandsupportPagesState extends State<HelpandsupportPages> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Need more help?',
          style: GoogleFonts.inclusiveSans(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            height: 1.2,
            color: const Color(0xFF113322),
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFE7FBE8),
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Transform.scale(
            scale: 0.8,
            child: BackButton(
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ),
      backgroundColor: const Color(0xFFE7FBE8),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            SizedBox(height: 30),
            Container(
              width: double.infinity,
              height: 80,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0x21113322), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 35),
                    Row(
                      children: [
                        SizedBox(width: 30),
                        Text(
                          'Frequently Asked Question',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                            color: Colors.black,
                          ),
                        ),
                        Spacer(),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 11,
                          color: Color(0xFF787F7C),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 80,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0x21113322), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 35),
                    Row(
                      children: [
                        SizedBox(width: 30),
                        Column(
                          children: [
                            Text(
                              'Skin Not Improving?',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              'Talk to an expert about it.',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                height: 1.2,
                                color: const Color(0x8F000000),
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 11,
                          color: Color(0xFF787F7C),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
