import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages2/analysis2_page.dart';

class Analysis3Page extends StatefulWidget {
  const Analysis3Page({super.key});

  @override
  State<Analysis3Page> createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<Analysis3Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE7FBE8),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 140),
              Column(
                children: [
                  Center(
                    child: Image(
                      image: AssetImage(
                        'images/8357bc55ec3339bd0103f0c57087fcaf-removebg-preview 1.png',
                      ),
                      width: 270,
                      height: 270,
                    ),
                  ),
                  Center(
                    child: Text(
                      'Oops No Result yet',
                      style: GoogleFonts.inclusiveSans(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                        color: Color(0xFF113322),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Center(
                    child: Text(
                      'There is no current analysis',
                      style: GoogleFonts.inclusiveSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                        color: Color(0xFF113322),
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      'on this page.',
                      style: GoogleFonts.inclusiveSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                        color: Color(0xFF113322),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const Analysis2Page();
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF113322),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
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
    );
  }
}
