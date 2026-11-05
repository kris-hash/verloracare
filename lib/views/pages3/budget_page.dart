import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BudgetPage extends StatefulWidget {
  const BudgetPage({super.key});

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  String selectedSkinType = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFECFDF5),
        leading: Transform.scale(
          scale: 0.7,
          child: BackButton(
            color: Colors.black,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ),
      backgroundColor: Color(0xFFECFDF5),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 190,
                    height: 80,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 10),
                        Text(
                          "How much can you spend\non a routine's skincare\nproducts?",

                          style: GoogleFonts.inclusiveSans(
                            color: Color(0xFF113322),
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 700,

              decoration: BoxDecoration(color: Color(0XFFE7FBE8)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Center(
                      child: Text(
                        "Monthly budget for your skincare routine",
                        style: GoogleFonts.inclusiveSans(
                          color: Color(0x87000000),
                          fontWeight: FontWeight.w500,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    AnimatedContainer(
                      duration: const Duration(seconds: 10),
                      curve: Curves.easeOut,
                      width: 300,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: selectedSkinType == 'Low Budget' ? 1.5 : 1.0,
                          color: selectedSkinType == 'Low Budget'
                              ? Colors.grey.shade600
                              : Colors.white,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedSkinType = selectedSkinType == 'Low Budget'
                                ? ''
                                : 'Low Budget';
                          });
                        },
                        child: Container(
                          color: Colors.transparent,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 25),
                                  Text(
                                    "Low Budget",
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF113322),
                                      height: 1.2,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "N17,000 - N57,000",
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xBA1E1E1E),
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 40),
                                child: Container(
                                  width: 15,
                                  height: 15,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: selectedSkinType == 'Low Budget'
                                        ? Colors.black
                                        : Colors.grey.shade300,
                                    shape: BoxShape.circle,
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Low Budget'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    AnimatedContainer(
                      duration: const Duration(seconds: 10),
                      curve: Curves.easeOut,
                      width: 300,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: selectedSkinType == 'Mid Budget' ? 1.5 : 1.0,
                          color: selectedSkinType == 'Mid Budget'
                              ? Colors.grey.shade600
                              : Colors.white,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedSkinType = selectedSkinType == 'Mid Budget'
                                ? ''
                                : 'Mid Budget';
                          });
                        },
                        child: Container(
                          color: Colors.transparent,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 25),
                                  Text(
                                    "Mid Budget",
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF113322),
                                      height: 1.2,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "N57,000 - N107,000",
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xBA1E1E1E),
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 40),
                                child: Container(
                                  width: 15,
                                  height: 15,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: selectedSkinType == 'Mid Budget'
                                        ? Colors.black
                                        : Colors.grey.shade300,
                                    shape: BoxShape.circle,
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Mid Budget'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    AnimatedContainer(
                      duration: const Duration(seconds: 10),
                      curve: Curves.easeOut,
                      width: 300,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: selectedSkinType == 'Premium' ? 1.5 : 1.0,
                          color: selectedSkinType == 'Premium'
                              ? Colors.grey.shade600
                              : Colors.white,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedSkinType = selectedSkinType == 'Premium'
                                ? ''
                                : 'Premium';
                          });
                        },
                        child: Container(
                          color: Colors.transparent,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 25),
                                  Text(
                                    "Premium",
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF113322),
                                      height: 1.2,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    "N107,000 - N200,000",
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xBA1E1E1E),
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 40),
                                child: Container(
                                  width: 15,
                                  height: 15,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: selectedSkinType == 'Premium'
                                        ? Colors.black
                                        : Colors.grey.shade300,
                                    shape: BoxShape.circle,
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Premium'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    AnimatedContainer(
                      duration: const Duration(seconds: 10),
                      curve: Curves.easeOut,
                      width: 300,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: selectedSkinType == 'Custom Budget'
                              ? 1.5
                              : 1.0,
                          color: selectedSkinType == 'Custom Budget'
                              ? Colors.grey.shade600
                              : Colors.white,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedSkinType =
                                selectedSkinType == 'Custom Budget'
                                ? ''
                                : 'Custom Budget';
                          });
                        },
                        child: Container(
                          color: Colors.transparent,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 25),
                                  Text(
                                    "Custom Budget",
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF113322),
                                      height: 1.2,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    "Enter your budget range",
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xBA1E1E1E),
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 40),
                                child: Container(
                                  width: 15,
                                  height: 15,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: selectedSkinType == 'Custom Budget'
                                        ? Colors.black
                                        : Colors.grey.shade300,
                                    shape: BoxShape.circle,
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selectedSkinType == 'Custom Budget'
                                          ? Colors.black
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: 300,
                      height: 140,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10),
                            Center(
                              child: Container(
                                width: double.infinity,
                                height: 40,

                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Color(0xFF9E9E9E)),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(width: 20),
                                    Text(
                                      "N0",
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF9E9E9E),
                                        height: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            Center(child: Text('To')),
                            SizedBox(height: 10),
                            Center(
                              child: Container(
                                width: double.infinity,
                                height: 40,

                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Color(0xFF9E9E9E)),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(width: 20),
                                    Text(
                                      "N0",
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF9E9E9E),
                                        height: 1.2,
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
                    SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF0F3823),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "Save",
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
          ],
        ),
      ),
    );
  }
}
