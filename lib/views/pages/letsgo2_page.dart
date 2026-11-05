import 'package:flutter/material.dart';

import "package:google_fonts/google_fonts.dart";
import 'package:verlora_care/views/pages/letsgo3_page.dart';

class Letsgo2Page extends StatefulWidget {
  const Letsgo2Page({super.key});

  @override
  State<Letsgo2Page> createState() => _Letsgo2PageState();
}

class _Letsgo2PageState extends State<Letsgo2Page> {
  String selectedSkinType = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFE7FBE8),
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
              Text(
                'How would you\ndescribe your skin?',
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
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0x9CFFFFFF),
                  border: Border.all(
                    width: selectedSkinType == 'Dry' ? 1.5 : 1.0,
                    color: selectedSkinType == 'Dry'
                        ? Colors.grey.shade600
                        : Colors.grey.shade400,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSkinType = selectedSkinType == 'Dry' ? '' : 'Dry';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 10),
                        const Image(
                          image: AssetImage('images/vector dry.png'),
                          width: 20,
                          height: 20,
                        ),
                        const SizedBox(width: 15),
                        Text(
                          'Dry',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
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
                              color: selectedSkinType == 'Dry'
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
              const SizedBox(height: 20),
        
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: 300,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0x9CFFFFFF),
                  border: Border.all(
                    width: selectedSkinType == 'Oily' ? 1.5 : 1.0,
                    color: selectedSkinType == 'Oily'
                        ? Colors.grey.shade600
                        : Colors.grey.shade400,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSkinType = selectedSkinType == 'Oily' ? '' : 'Oily';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 10),
                        const Image(
                          image: AssetImage('images/vector oily.png'),
                          width: 20,
                          height: 20,
                        ),
                        const SizedBox(width: 15),
                        Text(
                          'Oily',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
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
                              color: selectedSkinType == 'Oily'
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
              const SizedBox(height: 30),
        
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: 300,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0x9CFFFFFF),
                  border: Border.all(
                    width: selectedSkinType == 'Comb' ? 1.5 : 1.0,
                    color: selectedSkinType == 'Comb'
                        ? Colors.grey.shade600
                        : Colors.grey.shade400,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSkinType = selectedSkinType == 'Comb' ? '' : 'Comb';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 10),
                        const Image(
                          image: AssetImage('images/vector comb.png'),
                          width: 17,
                          height: 17,
                        ),
                        const SizedBox(width: 15),
                        Text(
                          'Combination',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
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
                              color: selectedSkinType == 'Comb'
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
              const SizedBox(height: 30),
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: 300,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0x9CFFFFFF),
                  border: Border.all(
                    width: selectedSkinType == 'Norm' ? 1.5 : 1.0,
                    color: selectedSkinType == 'Norm'
                        ? Colors.grey.shade600
                        : Colors.grey.shade400,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSkinType = selectedSkinType == 'Norm' ? '' : 'Norm';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 10),
                        const Image(
                          image: AssetImage('images/vector norm.png'),
                          width: 17,
                          height: 17,
                        ),
                        const SizedBox(width: 15),
                        Text(
                          'Normal',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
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
                              color: selectedSkinType == 'Norm'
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
        
              SizedBox(height: 30),
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: 300,
                height: 50,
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
                      selectedSkinType = selectedSkinType == 'Sure' ? '' : 'Sure';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 35),
                        Text(
                          "I'm not sure",
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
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
        
              SizedBox(height: 150),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const Letsgo3Page();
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
