import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages3/deleteaccount_page.dart';

class PrivacyPage extends StatefulWidget {
  const PrivacyPage({super.key});

  @override
  State<PrivacyPage> createState() => _PrivacyPageState();
}

class _PrivacyPageState extends State<PrivacyPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Privavy & Security',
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
              height: 100,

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
                    SizedBox(height: 30),
                    Row(
                      children: [
                        Image(image: AssetImage('images/Vector (6).png')),
                        SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your Data',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Learn how your information\nis kept.',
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
            SizedBox(height: 15),
            Container(
              width: double.infinity,
              height: 100,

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
                    SizedBox(height: 30),
                    Row(
                      children: [
                        Image(image: AssetImage('images/Group 35 (1).png')),
                        SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Skin photo',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Manage your photos and\nskin pictures.',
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
            SizedBox(height: 15),
            Container(
              width: double.infinity,
              height: 100,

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
                    SizedBox(height: 30),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),

                                  content: SizedBox(
                                    width: 300,
                                    child: Stack(
                                      children: [
                                        Positioned(
                                          top: 10,
                                          right: 16,
                                          child: GestureDetector(
                                            onTap: () => Navigator.pop(context),
                                            child: Container(
                                              padding: const EdgeInsets.all(4),
                                              decoration: const BoxDecoration(
                                                color: Color(0xFF113322),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.close,
                                                color: Colors.white,
                                                size: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            24,
                                            40,
                                            10,
                                            10,
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              FittedBox(
                                                child: Text(
                                                  "You've Deleted your Analysis",
                                                  textAlign: TextAlign.center,
                                                  style:
                                                      GoogleFonts.inclusiveSans(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        height: 1.3,
                                                        color: const Color(
                                                          0xFF113322,
                                                        ),
                                                      ),
                                                ),
                                              ),
                                              Center(
                                                child: Text(
                                                  "History",
                                                  style:
                                                      GoogleFonts.inclusiveSans(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        height: 1.3,
                                                        color: const Color(
                                                          0xFF113322,
                                                        ),
                                                      ),
                                                ),
                                              ),
                                              const SizedBox(height: 16),
                                              FittedBox(
                                                child: Text(
                                                  "To recover click Cancel or to permanently delete.",
                                                  textAlign: TextAlign.left,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    height: 1.4,
                                                    color: const Color(
                                                      0xFF113322,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                "click Confirm.",
                                                textAlign: TextAlign.left,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 8,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.4,
                                                  color: const Color(
                                                    0xFF113322,
                                                  ),
                                                ),
                                              ),

                                              const SizedBox(height: 25),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: TextButton(
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                            context,
                                                          ),
                                                      child: Text(
                                                        'Cancel',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color:
                                                                  const Color(
                                                                    0x66113322,
                                                                  ),
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 30),
                                                  Expanded(
                                                    child: TextButton(
                                                      onPressed: () {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) {
                                                              return DeleteaccountPage();
                                                            },
                                                          ),
                                                        );
                                                      },
                                                      child: Text(
                                                        'Confirm',
                                                        style:
                                                            GoogleFonts.poppins(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color:
                                                                  const Color(
                                                                    0xFF113322,
                                                                  ),
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Image(
                            image: AssetImage('images/Vector (7).png'),
                          ),
                        ),
                        SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Delete Analysis History',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Permanently delete your\nanalysis reports',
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
            SizedBox(height: 15),
            Container(
              width: double.infinity,
              height: 100,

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
                    SizedBox(height: 30),
                    Row(
                      children: [
                        Image(image: AssetImage('images/Vector (7).png')),
                        SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Delete Account',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Permanently delete your\naccounts and details.',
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
