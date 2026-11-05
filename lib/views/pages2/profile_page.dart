import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages2/analysis2_page.dart';
import 'package:verlora_care/views/pages2/notification_page.dart';
import 'package:verlora_care/views/pages2/progess2_page.dart';
import 'package:verlora_care/views/pages2/routine2_page.dart';
import 'package:verlora_care/views/pages3/budget_page.dart';
import 'package:verlora_care/views/pages3/delivery_page.dart';
import 'package:verlora_care/views/pages3/editprofile_pages.dart';
import 'package:verlora_care/views/pages3/helpandsupport_pages.dart';
import 'package:verlora_care/views/pages3/privacy_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:verlora_care/views/pages3/profile_image.dart';
import 'package:verlora_care/views/pages3/subscription_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String get fullName {
    return FirebaseAuth.instance.currentUser?.displayName?.trim() ?? '';
  }

  String get userEmail {
    return FirebaseAuth.instance.currentUser?.email ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFD),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: false,
            pinned: false,
            centerTitle: true,
            backgroundColor: const Color(0xFFFBFBFD),
            scrolledUnderElevation: 0,
            title: Text(
              'Profile',
              style: GoogleFonts.inclusiveSans(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                height: 1.2,
                color: const Color(0xFF113322),
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Transform.scale(
                scale: 0.8,
                child: BackButton(onPressed: () {}),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF113322),
                              width: 2,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(45),
                            child: ValueListenableBuilder<File?>(
                              valueListenable: profileImage,
                              builder: (context, file, _) {
                                return file != null
                                    ? Image.file(
                                        file,
                                        width: 90,
                                        height: 90,
                                        fit: BoxFit.cover,
                                      )
                                    : const Icon(Icons.person, size: 40);
                              },
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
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
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    spreadRadius: 1,
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.camera_alt,
                                  color: Color(0xFF113322),
                                  size: 15,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Text(
                          fullName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                            color: Color(0xFF113322),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          userEmail,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            height: 1.2,
                            color: Color(0xFF113322),
                          ),
                        ),
                        SizedBox(height: 15),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const EditprofilePages(),
                              ),
                            );
                          },
                          child: Container(
                            width: 80,
                            height: 25,

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Color(0x21113322),
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  spreadRadius: 1,
                                  blurRadius: 2,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image(
                                  image: AssetImage('images/Group (1).png'),
                                  color: Color(0xFF113322),
                                  width: 10,
                                  height: 10,
                                ),
                                Text(
                                  'Edit profile',
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    color: Color(0xFF113322),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),
                  Container(
                    width: double.infinity,
                    height: 340,

                    decoration: BoxDecoration(
                      color: Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10),
                          Text(
                            'My Corner',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(height: 10),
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
                            child: Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Vector (8).png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'My info',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Routine2Page();
                                  },
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Vector (9).png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Skin routine',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                          SizedBox(height: 10),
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
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Group (2).png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Analysis history',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                          SizedBox(height: 10),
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
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Group 119.png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Notification',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Progess2Page();
                                  },
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Vector (10).png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Skin progress',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: 280,

                    decoration: BoxDecoration(
                      color: Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10),
                          Text(
                            'Subscription & Resources',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return SubscriptionPage();
                                  },
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Group 120.png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Subscription overview',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return PrivacyPage();
                                  },
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Group (3).png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Pivacy & Security',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                          SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            height: 50,

                            decoration: BoxDecoration(
                              color: const Color(0xFFFBFBFD),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Container(
                                        width: 25,
                                        height: 25,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            40,
                                          ),
                                          color: Color(0xFFF7F7F7),
                                        ),
                                        child: Image(
                                          image: AssetImage(
                                            'images/Vector (11).png',
                                          ),
                                          width: 15,
                                          height: 15,
                                        ),
                                      ),
                                      SizedBox(width: 15),
                                      Text(
                                        'Settings',
                                        style: GoogleFonts.inclusiveSans(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          height: 1.2,
                                          color: Color(0xAB000000),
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
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return HelpandsupportPages();
                                  },
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Group 120.png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Help & Support',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: 220,

                    decoration: BoxDecoration(
                      color: Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10),
                          Text(
                            'Order',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            height: 50,

                            decoration: BoxDecoration(
                              color: const Color(0xFFFBFBFD),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Container(
                                        width: 25,
                                        height: 25,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            40,
                                          ),
                                          color: Color(0xFFF7F7F7),
                                        ),
                                        child: Image(
                                          image: AssetImage(
                                            'images/Group (4).png',
                                          ),
                                          width: 15,
                                          height: 15,
                                        ),
                                      ),
                                      SizedBox(width: 15),
                                      Text(
                                        'Order history',
                                        style: GoogleFonts.inclusiveSans(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          height: 1.2,
                                          color: Color(0xAB000000),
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
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return BudgetPage();
                                  },
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Group (5).png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Budget',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return DeliveryPage();
                                  },
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: const Color(0xFFFBFBFD),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                            color: Color(0xFFF7F7F7),
                                          ),
                                          child: Image(
                                            image: AssetImage(
                                              'images/Group 117.png',
                                            ),
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Delivery address',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: Color(0xAB000000),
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
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: 150,

                    decoration: BoxDecoration(color: const Color(0xFFFBFBFD)),
                    child: Column(
                      children: [
                        Center(
                          child: Column(
                            children: [
                              SizedBox(height: 20),
                              Text(
                                'Velora',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  height: 1.2,
                                  color: Color(0xAB000000),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Version:',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                height: 1.2,
                                color: Color(0xAB000000),
                              ),
                            ),
                            Text(
                              'v1.1.0',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                height: 1.2,
                                color: Color(0xAB000000),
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
          ),
        ],
      ),
    );
  }
}
