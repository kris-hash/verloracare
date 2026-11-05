import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/app/mobile/auth_layout.dart';

class Letsgo5Page extends StatefulWidget {
  const Letsgo5Page({super.key});

  @override
  State<Letsgo5Page> createState() => _Letsgo5PageState();
}

class _Letsgo5PageState extends State<Letsgo5Page> {
  String selectedSkinType = '';

  @override
  void dispose() {
    super.dispose();
  }

  void letsgo5Page() {
    popPage();
  }

  void popPage() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE7FBE8),
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: BackButton(
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ),
      backgroundColor: const Color(0xFFE7FBE8),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "What's currently in\nyour routine?",
                style: GoogleFonts.inclusiveSans(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF113322),
                  height: 1.2,
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(seconds: 10),
                    curve: Curves.easeOut,
                    width: 90,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Color(0x9CFFFFFF),
                      border: Border.all(
                        width: selectedSkinType == 'Cleaner' ? 1.2 : 1.0,
                        color: selectedSkinType == 'Cleaner'
                            ? Colors.grey.shade500
                            : Colors.grey.shade400,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSkinType = selectedSkinType == 'Cleaner'
                              ? ''
                              : 'Cleaner';
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image(
                                  image: AssetImage("images/cream.png"),
                                  width: 55,
                                  height: 55,
                                ),
                                SizedBox(width: 7),
                                Container(
                                  width: 14,
                                  height: 14,
                                  padding: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Cleaner'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                'Cleaner',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  AnimatedContainer(
                    duration: const Duration(seconds: 10),
                    curve: Curves.easeOut,
                    width: 90,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Color(0x9CFFFFFF),
                      border: Border.all(
                        width: selectedSkinType == 'Moisturizer' ? 1.2 : 1.0,
                        color: selectedSkinType == 'Moisturizer'
                            ? Colors.grey.shade500
                            : Colors.grey.shade400,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSkinType = selectedSkinType == 'Moisturizer'
                              ? ''
                              : 'Moisturizer';
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image(
                                  image: AssetImage("images/moisturizer.png"),
                                  width: 55,
                                  height: 55,
                                ),
                                SizedBox(width: 7),
                                Container(
                                  width: 14,
                                  height: 14,
                                  padding: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Moisturizer'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                'Moisturizer',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  AnimatedContainer(
                    duration: const Duration(seconds: 10),
                    curve: Curves.easeOut,
                    width: 90,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Color(0x9CFFFFFF),
                      border: Border.all(
                        width: selectedSkinType == 'Serum' ? 1.2 : 1.0,
                        color: selectedSkinType == 'Serum'
                            ? Colors.grey.shade500
                            : Colors.grey.shade400,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSkinType = selectedSkinType == 'Serum'
                              ? ''
                              : 'Serum';
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image(
                                  image: AssetImage("images/serum.png"),
                                  width: 55,
                                  height: 55,
                                ),
                                SizedBox(width: 7),
                                Container(
                                  width: 14,
                                  height: 14,
                                  padding: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Serum'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                'Serum',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(seconds: 10),
                    curve: Curves.easeOut,
                    width: 90,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Color(0x9CFFFFFF),
                      border: Border.all(
                        width: selectedSkinType == 'Toner' ? 1.2 : 1.0,
                        color: selectedSkinType == 'Toner'
                            ? Colors.grey.shade500
                            : Colors.grey.shade400,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSkinType = selectedSkinType == 'Toner'
                              ? ''
                              : 'Toner';
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image(
                                  image: AssetImage("images/Toner.png"),
                                  width: 55,
                                  height: 55,
                                ),
                                SizedBox(width: 7),
                                Container(
                                  width: 14,
                                  height: 14,
                                  padding: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Toner'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                'Toner',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  AnimatedContainer(
                    duration: const Duration(seconds: 10),
                    curve: Curves.easeOut,
                    width: 90,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Color(0x9CFFFFFF),
                      border: Border.all(
                        width: selectedSkinType == 'facemask' ? 1.2 : 1.0,
                        color: selectedSkinType == 'facemask'
                            ? Colors.grey.shade500
                            : Colors.grey.shade400,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSkinType = selectedSkinType == 'facemask'
                              ? ''
                              : 'facemask';
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image(
                                  image: AssetImage("images/facemask.png"),
                                  width: 55,
                                  height: 55,
                                ),
                                SizedBox(width: 7),
                                Container(
                                  width: 14,
                                  height: 14,
                                  padding: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'facemask'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                'Facial mask',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  AnimatedContainer(
                    duration: const Duration(seconds: 10),
                    curve: Curves.easeOut,
                    width: 90,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Color(0x9CFFFFFF),
                      border: Border.all(
                        width: selectedSkinType == 'Treatment' ? 1.2 : 1.0,
                        color: selectedSkinType == 'Treatment'
                            ? Colors.grey.shade500
                            : Colors.grey.shade400,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSkinType = selectedSkinType == 'Treatment'
                              ? ''
                              : 'Treatment';
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image(
                                  image: AssetImage("images/Treatment.png"),
                                  width: 55,
                                  height: 55,
                                ),
                                SizedBox(width: 7),
                                Container(
                                  width: 14,
                                  height: 14,
                                  padding: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Treatment'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                'Treatment',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(seconds: 10),
                    curve: Curves.easeOut,
                    width: 90,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Color(0x9CFFFFFF),
                      border: Border.all(
                        width: selectedSkinType == 'Nothing' ? 1.2 : 1.0,
                        color: selectedSkinType == 'Nothing'
                            ? Colors.grey.shade500
                            : Colors.grey.shade400,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSkinType = selectedSkinType == 'Nothing'
                              ? ''
                              : 'Nothing';
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(width: 64),
                                Container(
                                  width: 14,
                                  height: 14,
                                  padding: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Nothing'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 43),
                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                'Nothing',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  height: 1.2,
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
              SizedBox(height: 210),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const AuthLayout();
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF0F3823),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Continue",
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
    );
  }
}
