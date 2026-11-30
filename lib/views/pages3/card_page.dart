import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages3/subscription_page.dart';

class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  bool _isExpanded = false;
  @override
  Widget build(BuildContext context) {
    const Duration globalAnimationDuration = Duration(seconds: 10);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Credit or debit Card',
          style: GoogleFonts.inclusiveSans(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            height: 1.2,
            color: const Color(0xFF113322),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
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
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                'All fields required',
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                  color: const Color(0xA1333333),
                ),
              ),
              SizedBox(height: 30),
              AnimatedContainer(
                duration: globalAnimationDuration,
                curve: Curves.easeInOutCubic,
                width: _isExpanded ? 300.0 : 280.0,
                height: 55,
                child: AnimatedTheme(
                  data: Theme.of(context).copyWith(
                    inputDecorationTheme: const InputDecorationTheme(
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  duration: globalAnimationDuration,
                  child: TextField(
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    onTap: () {
                      setState(() {
                        _isExpanded = true;
                      });
                    },
                    onSubmitted: (value) {
                      FocusScope.of(context).unfocus();
                      setState(() {
                        _isExpanded = false;
                      });
                    },
                    onTapOutside: (event) {
                      FocusScope.of(context).unfocus();
                      setState(() {
                        _isExpanded = false;
                      });
                    },
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: const Color(0xFF113322),
                    ),
                    decoration: InputDecoration(
                      label: Text(
                        'Card Number',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      floatingLabelStyle: GoogleFonts.inter(
                        color: Colors.grey.shade600,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      labelStyle: GoogleFonts.inter(
                        color: Colors.grey.shade600,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 1,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          width: 1.5,
                          color: Color(0xFF113322),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  SizedBox(
                    width: 100,
                    height: 45,
                    child: TextField(
                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        hint: Text(
                          'MM/YY',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(
                    width: 100,
                    height: 45,
                    child: TextField(
                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        hint: Text(
                          'CVV',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 250),
              Row(
                children: [
                  Image(
                    image: AssetImage("images/Group 2 (2).png"),
                    width: 45,
                    height: 45,
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'velora Premium',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        'Your personal',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        'Skin assistance',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        '(Velora',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                      Text(
                        'Skincare)',
                        style: GoogleFonts.inclusiveSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF113322),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Text(
                    '13,000.00/month',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF113322),
                      height: 1.2,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SubscriptionPage();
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock, color: Colors.white, size: 15),
                      SizedBox(width: 5),
                      Text(
                        "Save card",
                        style: GoogleFonts.inclusiveSans(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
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
