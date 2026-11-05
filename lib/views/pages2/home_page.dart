import 'package:flutter/material.dart';

import 'dart:io';

import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:verlora_care/views/pages2/analysis2_page.dart';
import 'package:verlora_care/views/pages2/notification_page.dart';
import 'package:verlora_care/views/pages3/editprofile_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:verlora_care/views/pages3/profile_image.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String get firstName {
    final name = FirebaseAuth.instance.currentUser?.displayName?.trim() ?? '';
    if (name.isEmpty) return '';
    return name.split(' ').first;
  }

  int selectedDay = 1;

  @override
  void initState() {
    super.initState();
    loadProfileImage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE7FBE8),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return EditprofilePages();
                          },
                        ),
                      );
                    },
                    child: ValueListenableBuilder<File?>(
                      valueListenable: profileImage,
                      builder: (context, file, _) {
                        return Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            image: file != null
                                ? DecorationImage(
                                    image: FileImage(file),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: file == null ? const Icon(Icons.person) : null,
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        firstName.isEmpty ? 'Hello,' : 'Hello $firstName,',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        'Welcome back!,',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Image(
                        image: AssetImage('images/Group (4).png'),
                        width: 15,
                        height: 15,
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return NotificationPage();
                          },
                        ),
                      );
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: SizedBox(
                        width: 25,
                        height: 25,
                        child: Lottie.asset(
                          'assests/lotties/Notification.json',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  color: Color(0xFF113322),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20),
                          Text(
                            'Analyze Your Skin',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            'Take the guess work out of\nyour skincare with insight\nmade for your skin.',
                            style: GoogleFonts.inter(
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height: 25),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Analysis2Page();
                                  },
                                ),
                              );
                            },
                            child: Container(
                              height: 23,
                              width: 90,

                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Start Analysis',
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF113322),
                                      height: 1.2,
                                      fontSize: 7,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.arrow_forward,
                                    size: 7,
                                    color: Color(0xFF113322),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Container(
                        width: 100,
                        height: 100,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          image: DecorationImage(
                            image: AssetImage('images/Frame 37.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  'Streaks 🔥',
                  style: GoogleFonts.inclusiveSans(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
              ),
              SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: List.generate(9, (index) {
                    int dayNumber = index + 1;
                    bool isActive = selectedDay == dayNumber;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedDay = dayNumber;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 10),
                        width: isActive ? 50 : 45,
                        height: isActive ? 70 : 65,
                        decoration: BoxDecoration(
                          color: isActive
                              ? const Color(0xFF113322).withValues(alpha: 0.11)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFF113322),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Day',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: const Color(0xFF113322),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '$dayNumber',
                              style: GoogleFonts.inclusiveSans(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: const Color(0xFF113322),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),

              SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 150,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20),
                          Text(
                            'Your skin insight',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF113322),
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '78',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 25,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF113322),
                                  height: 1.2,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 7),
                                child: Text(
                                  '/100',
                                  style: GoogleFonts.inclusiveSans(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF113322),
                                    height: 1.2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 22),
                          Text(
                            'Your skin is healthy\nexcept some minor concerns\nand breakouts',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF113322),
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Container(
                        width: 100,
                        height: 100,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          image: DecorationImage(
                            image: AssetImage('images/Variant5.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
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
