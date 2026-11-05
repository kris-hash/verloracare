import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages/letsgo4_page.dart';

class Letsgo3Page extends StatefulWidget {
  const Letsgo3Page({super.key});

  @override
  State<Letsgo3Page> createState() => _Letsgo3PageState();
}

class _Letsgo3PageState extends State<Letsgo3Page> {
  final Set<String> selectedImprovements = {};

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
                'What would you like\nto improve?',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF113322),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selectedImprovements.contains('Breakouts')) {
                          selectedImprovements.remove('Breakouts');
                        } else {
                          selectedImprovements.add('Breakouts');
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      width: 150,
                      height: 65,
                      decoration: BoxDecoration(
                        color: const Color(0x9CFFFFFF),
                        border: Border.all(
                          color: selectedImprovements.contains('Breakouts')
                              ? Colors.grey.shade600
                              : Colors.grey.shade400,
                          width: selectedImprovements.contains('Breakouts')
                              ? 1.5
                              : 0.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Breakouts',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF113322),
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selectedImprovements.contains('Dark spots')) {
                          selectedImprovements.remove('Dark spots');
                        } else {
                          selectedImprovements.add('Dark spots');
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      width: 125,
                      height: 65,
                      decoration: BoxDecoration(
                        color: const Color(0x9CFFFFFF),
                        border: Border.all(
                          color: selectedImprovements.contains('Dark spots')
                              ? Colors.grey.shade600
                              : Colors.grey.shade400,
                          width: selectedImprovements.contains('Dark spots')
                              ? 1.5
                              : 0.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Dark spots',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF113322),
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (selectedImprovements.contains('Uneven tone')) {
                      selectedImprovements.remove('Uneven tone');
                    } else {
                      selectedImprovements.add('Uneven tone');
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  width: 300,
                  height: 65,
                  decoration: BoxDecoration(
                    color: const Color(0x9CFFFFFF),
                    border: Border.all(
                      color: selectedImprovements.contains('Uneven tone')
                          ? Colors.grey.shade600
                          : Colors.grey.shade400,
                      width: selectedImprovements.contains('Uneven tone')
                          ? 1.5
                          : 0.5,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 25),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Uneven tone',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (selectedImprovements.contains('Dryness')) {
                      selectedImprovements.remove('Dryness');
                    } else {
                      selectedImprovements.add('Dryness');
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  width: 300,
                  height: 65,
                  decoration: BoxDecoration(
                    color: const Color(0x9CFFFFFF),
                    border: Border.all(
                      color: selectedImprovements.contains('Dryness')
                          ? Colors.grey.shade600
                          : Colors.grey.shade400,
                      width: selectedImprovements.contains('Dryness')
                          ? 1.5
                          : 0.5,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 25),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Dryness',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selectedImprovements.contains('Oiliness')) {
                          selectedImprovements.remove('Oiliness');
                        } else {
                          selectedImprovements.add('Oiliness');
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      width: 150,
                      height: 65,
                      decoration: BoxDecoration(
                        color: const Color(0x9CFFFFFF),
                        border: Border.all(
                          color: selectedImprovements.contains('Oiliness')
                              ? Colors.grey.shade600
                              : Colors.grey.shade400,
                          width: selectedImprovements.contains('Oiliness')
                              ? 1.5
                              : 0.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Oiliness',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF113322),
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selectedImprovements.contains('Texture')) {
                          selectedImprovements.remove('Texture');
                        } else {
                          selectedImprovements.add('Texture');
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      width: 125,
                      height: 65,
                      decoration: BoxDecoration(
                        color: const Color(0x9CFFFFFF),
                        border: Border.all(
                          color: selectedImprovements.contains('Texture')
                              ? Colors.grey.shade600
                              : Colors.grey.shade400,
                          width: selectedImprovements.contains('Texture')
                              ? 1.5
                              : 0.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Texture',
                          style: GoogleFonts.inclusiveSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF113322),
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (selectedImprovements.contains('Pores')) {
                      selectedImprovements.remove('Pores');
                    } else {
                      selectedImprovements.add('Pores');
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  width: 300,
                  height: 65,
                  decoration: BoxDecoration(
                    color: const Color(0x9CFFFFFF),
                    border: Border.all(
                      color: selectedImprovements.contains('Pores')
                          ? Colors.grey.shade600
                          : Colors.grey.shade400,
                      width: selectedImprovements.contains('Pores') ? 1.5 : 0.5,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 25),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Pores',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (selectedImprovements.contains('General skin health')) {
                      selectedImprovements.remove('General skin health');
                    } else {
                      selectedImprovements.add('General skin health');
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  width: 300,
                  height: 65,
                  decoration: BoxDecoration(
                    color: const Color(0x9CFFFFFF),
                    border: Border.all(
                      color:
                          selectedImprovements.contains('General skin health')
                          ? Colors.grey.shade600
                          : Colors.grey.shade400,
                      width:
                          selectedImprovements.contains('General skin health')
                          ? 1.5
                          : 0.5,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 25),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'General skin health',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 65),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const Letsgo4Page();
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
