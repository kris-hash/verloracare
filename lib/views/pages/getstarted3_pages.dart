import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages/register_page.dart';

class Getstarted3Pages extends StatefulWidget {
  const Getstarted3Pages({super.key});

  @override
  State<Getstarted3Pages> createState() => _Getstarted3PagesState();
}

class _Getstarted3PagesState extends State<Getstarted3Pages> {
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
              SizedBox(height: 10),
              Text(
                'Your skin deservers\na personalised\napproach.',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF113322),
                  height: 1.2,
                ),
              ),
              SizedBox(height: 15),
              Text(
                'Understand your skin,discover what it needs,',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF113322),
                  height: 1.2,
                ),
              ),
              Text(
                'and get recommendations tailored to',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF113322),
                  height: 1.2,
                ),
              ),
              Text(
                'help you build a routine that works\nfor you',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF113322),
                  height: 1.2,
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage('images/girl2.png'),
                    width: 280,
                    height: 300,
                  ),
                ],
              ),
              SizedBox(height: 100),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return RegisterPage();
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF113322),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Create My Profile",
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
