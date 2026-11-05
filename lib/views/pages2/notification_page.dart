import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  bool isSwitched = false;
  bool isSwitche = false;
  bool isSwitch = false;
  bool isSwitc = false;
  bool isSwit = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            height: 1.2,
            color: Color(0xFF113322),
          ),
        ),
        centerTitle: true,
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
      backgroundColor: Color(0xFFE7FBE8),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 25),
                          Text(
                            'Morning Routines',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            '8:00 AM',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Transform.scale(
                        scale: 0.9,
                        child: Switch(
                          value: isSwitched,
                          onChanged: (bool value) {
                            setState(() {
                              isSwitched = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 25),
                          Text(
                            'Evening Routines',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            '8:00 AM',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Transform.scale(
                        scale: 0.9,
                        child: Switch(
                          value: isSwitche,
                          onChanged: (bool value) {
                            setState(() {
                              isSwitche = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 25),
                          Text(
                            'Re-analysis Reminder',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            '8:00 AM',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Transform.scale(
                        scale: 0.9,
                        child: Switch(
                          value: isSwitch,
                          onChanged: (bool value) {
                            setState(() {
                              isSwitch = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
              Container(
                width: double.infinity,
                height: 160,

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
                  padding: const EdgeInsets.only(top: 20, left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: 25),
                          Text(
                            'Skin-progress Reminder',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(width: 70),
                          Transform.scale(
                            scale: 0.9,
                            child: Switch(
                              value: isSwitc,
                              onChanged: (bool value) {
                                setState(() {
                                  isSwitc = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: 25),
                          Text(
                            'Special Offers',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(width: 120),
                          Transform.scale(
                            scale: 0.9,
                            child: Switch(
                              value: isSwit,
                              onChanged: (bool value) {
                                setState(() {
                                  isSwit = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
