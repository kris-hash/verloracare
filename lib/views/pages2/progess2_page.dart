import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages2/analysis3_page.dart';

class Progess2Page extends StatefulWidget {
  const Progess2Page({super.key});

  @override
  State<Progess2Page> createState() => _Progess2PageState();
}

class _Progess2PageState extends State<Progess2Page> {
  bool isWeeklySelected = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF1F1E7),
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
      backgroundColor: Color(0xFFF1F1E7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Skin Journey',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                  color: Color(0xFF113322),
                ),
              ),
              SizedBox(height: 20),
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
                      blurRadius: 2,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image(image: AssetImage('images/Vector (2).png')),
                              SizedBox(width: 7),
                              Text(
                                'Skin insight Score',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  height: 1.2,
                                  color: Color(0xFF113322),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                '78',
                                style: GoogleFonts.inter(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  height: 1.2,
                                  color: Color(0xFF113322),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Text(
                                  '/100',
                                  style: GoogleFonts.inclusiveSans(
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    color: Color(0xFF113322),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Container(
                                width: 50,
                                height: 18,

                                decoration: BoxDecoration(
                                  color: Color(0xA1113322),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Since your first analysis',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2,
                                  color: Color(0xFF113322),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Spacer(),
                      Container(
                        width: 90,
                        height: 85,

                        decoration: BoxDecoration(
                          color: Color(0xFFE7FBE8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 15),
                              Text(
                                'Great Progress!',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                  height: 1.2,
                                  color: Color(0xFF113322),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Your skin is\nhealthier,with few\nbreakouts.',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 7.6,
                                  fontWeight: FontWeight.w500,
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
              ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 250,

                decoration: BoxDecoration(
                  color: Color(0x8AFFFFFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image(
                        image: AssetImage('images/Group 69.png'),
                        width: 220,
                        height: 220,
                      ),
                      Row(
                        children: [
                          Text(
                            'Aug 5',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(width: 40),
                          Text(
                            'Aug 10',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(width: 30),
                          Text(
                            'Aug 15',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                          SizedBox(width: 40),
                          Text(
                            'Aug 20',
                            style: GoogleFonts.inclusiveSans(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF113322),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isWeeklySelected = !isWeeklySelected;
                    });
                  },
                  child: Container(
                    width: 162,
                    height: 30,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFF113322),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isWeeklySelected = true;
                            });
                          },
                          child: Container(
                            width: 80,
                            height: 30,
                            decoration: BoxDecoration(
                              color: isWeeklySelected
                                  ? const Color(0xFF113322)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Center(
                              child: Text(
                                'Weekly',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  height: 1.2,
                                  color: isWeeklySelected
                                      ? Colors.white
                                      : const Color(0xFF113322),
                                ),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isWeeklySelected = false;
                            });
                          },
                          child: Container(
                            width: 80,
                            height: 30,
                            decoration: BoxDecoration(
                              color: !isWeeklySelected
                                  ? const Color(0xFF113322)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Center(
                              child: Text(
                                'Monthly',
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  height: 1.2,
                                  color: !isWeeklySelected
                                      ? Colors.white
                                      : const Color(0xFF113322),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Skin Health Overview',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                  color: Color(0xFF113322),
                ),
              ),
              SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      width: 70,
                      height: 100,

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
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 15),
                            Image(image: AssetImage('images/Vector (3).png')),
                            SizedBox(height: 5),
                            Text(
                              'Hydration',
                              style: GoogleFonts.inter(
                                fontSize: 8.2,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Color(0xFF113322),
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  '82',
                                  style: GoogleFonts.inter(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    color: Color(0xFF113322),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    '/100',
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      height: 1.2,
                                      color: Color(0xFF113322),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      width: 70,
                      height: 100,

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
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 15),
                            Image(
                              image: AssetImage(
                                'images/8f09687e33f98778adf9bdb0dc4c6160-removebg-preview 1.png',
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Pure clarity',
                              style: GoogleFonts.inter(
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Color(0xFF113322),
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  '76',
                                  style: GoogleFonts.inter(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    color: Color(0xFF113322),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    '/100',
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      height: 1.2,
                                      color: Color(0xFF113322),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      width: 70,
                      height: 100,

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
                        padding: const EdgeInsets.symmetric(horizontal: 9),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 15),
                            Image(image: AssetImage('images/Vector (4).png')),
                            SizedBox(height: 5),
                            FittedBox(
                              child: Text(
                                'Acne/Blemishes',
                                style: GoogleFonts.inter(
                                  fontSize: 7,
                                  fontWeight: FontWeight.bold,
                                  height: 1.2,
                                  color: Color(0xFF113322),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  '69',
                                  style: GoogleFonts.inter(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    color: Color(0xFF113322),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    '/100',
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      height: 1.2,
                                      color: Color(0xFF113322),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      width: 70,
                      height: 100,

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
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 30),
                            Text(
                              'Skin Barrier',
                              style: GoogleFonts.inter(
                                fontSize: 8.2,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Color(0xFF113322),
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  '83',
                                  style: GoogleFonts.inter(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    color: Color(0xFF113322),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    '/100',
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      height: 1.2,
                                      color: Color(0xFF113322),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: Text(
                  'Compare Your Progress',
                  style: GoogleFonts.inclusiveSans(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    color: Color(0xFF113322),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Previous',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          color: Color(0xFF113322),
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Aug 15,2026',
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          color: Color(0xFF113322),
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Aug 20,2026',
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                height: 300,
                width: 340,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.all(12.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Image(
                          image: AssetImage(
                            'images/c9bd8d60dc982c086526a7064d004ae4 1.png',
                          ),

                          fit: BoxFit.cover,
                          height: double.infinity,
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: Image(
                          image: AssetImage(
                            'images/911c2cf7e33781a5b8993085c210f881 1 (2).png',
                          ),

                          fit: BoxFit.cover,
                          height: double.infinity,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const Analysis3Page();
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
