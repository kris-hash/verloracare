import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages2/camera_page.dart';
import 'package:verlora_care/views/pages3/pickimage_page.dart';

class Analysis2Page extends StatefulWidget {
  const Analysis2Page({super.key});

  @override
  State<Analysis2Page> createState() => _Analysis2PageState();
}

class _Analysis2PageState extends State<Analysis2Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
      backgroundColor: Color(0xFFE7FBE8),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Center(
                child: Text(
                  'Choose an option',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    color: Color(0xFF113322),
                  ),
                ),
              ),
              SizedBox(height: 50),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return CameraPage();
                      },
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 130,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0x21113322), width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(35),
                            color: Color(0xFFD9D9D9),
                          ),
                          child: Image(image: AssetImage('images/Vector.png')),
                        ),
                        SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 50),
                            Text(
                              'Take a photo',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Color(0xFF113322),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Use your camera',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                height: 1.2,
                                color: Color(0xFF113322),
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(Icons.arrow_forward_ios_rounded, size: 13),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 25),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return PickimagePage();
                      },
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 130,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0x21113322), width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(35),
                            color: Color(0xFFD9D9D9),
                          ),
                          child: Image(image: AssetImage('images/photo.png')),
                        ),
                        SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 50),
                            Text(
                              'Upload a photo',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Color(0xFF113322),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Upload from gallery',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                height: 1.2,
                                color: Color(0xFF113322),
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(Icons.arrow_forward_ios_rounded, size: 13),
                      ],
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
