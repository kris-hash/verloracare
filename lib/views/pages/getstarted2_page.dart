import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages/getstarted3_pages.dart';

class Getstarted2Page extends StatefulWidget {
  const Getstarted2Page({super.key});

  @override
  State<Getstarted2Page> createState() => _Getstarted2PageState();
}

class _Getstarted2PageState extends State<Getstarted2Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE7FBE8),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 80),
              Text(
                'Capture.Analyze.\nUnderstand.',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF113322),
                  height: 1.2,
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      color: Color(0xFFD9D9D9),
                    ),
                    child: Image(image: AssetImage('images/Vector.png')),
                  ),

                  SizedBox(width: 30),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Capture',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Take a close photo',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        'of your skin',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      color: Color(0xFFD9D9D9),
                    ),
                    child: Image(image: AssetImage('images/Vector (1).png')),
                  ),

                  SizedBox(width: 30),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Analyze',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Get your photo analyzed',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        'to get a routine.',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      color: Color(0xFFD9D9D9),
                    ),
                    child: Image(
                      image: AssetImage(
                        'images/e2432e3819694e94b53f9b24e32ff9a6-removebg-preview 1.png',
                      ),
                    ),
                  ),

                  SizedBox(width: 30),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Personalize',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Your skin,your needs.',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        'your personalized routine.',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      color: Color(0xFFD9D9D9),
                    ),
                    child: Image(image: AssetImage('images/Group.png')),
                  ),

                  SizedBox(width: 30),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recommend',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Helps recommend what',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        'your skin really needs.',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 150),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Color(0xFF113322).withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Color(0xFF113322),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),

              // Solid Forest Green "Get started" Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return Getstarted3Pages();
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF113322),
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
    );
  }
}
