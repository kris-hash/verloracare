import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages/letsgo5_page.dart';

class Letsgo4Page extends StatefulWidget {
  const Letsgo4Page({super.key});

  @override
  State<Letsgo4Page> createState() => _Letsgo4PageState();
}

class _Letsgo4PageState extends State<Letsgo4Page> {
  String selectedSkinType = '';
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
                'How sensitive is\nyour skin?',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF113322),
                  height: 1.2,
                ),
              ),
              SizedBox(height: 30),
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: 300,
                height: 65,
                decoration: BoxDecoration(
                  color: Color(0x9CFFFFFF),
                  border: Border.all(
                    width: selectedSkinType == 'Sensitive' ? 1.5 : 1.0,
                    color: selectedSkinType == 'Sensitive'
                        ? Colors.grey.shade600
                        : Colors.grey.shade400,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSkinType = selectedSkinType == 'Sensitive'
                          ? ''
                          : 'Sensitive';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 35),
                        Text(
                          "Not Sensitive",
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF113322),
                            height: 1.2,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 20,
                          height: 20,
                          padding: const EdgeInsets.all(2),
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
                              color: selectedSkinType == 'Sensitive'
                                  ? Colors.black
                                  : Colors.grey.shade300,
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: 300,
                height: 65,
                decoration: BoxDecoration(
                  color: Color(0x9CFFFFFF),
                  border: Border.all(
                    width: selectedSkinType == 'Occasionally' ? 1.5 : 1.0,
                    color: selectedSkinType == 'Occasionally'
                        ? Colors.grey.shade600
                        : Colors.grey.shade400,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSkinType = selectedSkinType == 'Occasionally'
                          ? ''
                          : 'Occasionally';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 35),
                        Text(
                          "Occasionally\nsensitive",
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF113322),
                            height: 1.2,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 20,
                          height: 20,
                          padding: const EdgeInsets.all(2),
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
                              color: selectedSkinType == 'Occasionally'
                                  ? Colors.black
                                  : Colors.grey.shade300,
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: 300,
                height: 65,
                decoration: BoxDecoration(
                  color: Color(0x9CFFFFFF),
                  border: Border.all(
                    width: selectedSkinType == 'Very' ? 1.5 : 1.0,
                    color: selectedSkinType == 'Very'
                        ? Colors.grey.shade600
                        : Colors.grey.shade400,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSkinType = selectedSkinType == 'Very'
                          ? ''
                          : 'Very';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 35),
                        Text(
                          "Very sensitive",
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF113322),
                            height: 1.2,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 20,
                          height: 20,
                          padding: const EdgeInsets.all(2),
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
                              color: selectedSkinType == 'Very'
                                  ? Colors.black
                                  : Colors.grey.shade300,
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: 300,
                height: 65,
                decoration: BoxDecoration(
                  color: Color(0x9CFFFFFF),
                  border: Border.all(
                    width: selectedSkinType == 'Sure' ? 1.5 : 1.0,
                    color: selectedSkinType == 'Sure'
                        ? Colors.grey.shade600
                        : Colors.grey.shade400,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSkinType = selectedSkinType == 'Sure'
                          ? ''
                          : 'Sure';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 35),
                        Text(
                          "Not sure",
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF113322),
                            height: 1.2,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 20,
                          height: 20,
                          padding: const EdgeInsets.all(2),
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
                              color: selectedSkinType == 'Sure'
                                  ? Colors.black
                                  : Colors.grey.shade300,
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 180),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const Letsgo5Page();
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
