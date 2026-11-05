import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SetdeliveryPage extends StatefulWidget {
  const SetdeliveryPage({super.key});

  @override
  State<SetdeliveryPage> createState() => _SetdeliveryPageState();
}

class _SetdeliveryPageState extends State<SetdeliveryPage> {
  TextEditingController controllerEmail = TextEditingController();

  @override
  void dispose() {
    controllerEmail.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFBFBFD),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 80),
              Row(
                children: [
                  Text(
                    'Delivery Address',
                    style: GoogleFonts.inclusiveSans(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                      color: Color(0xFF113322),
                    ),
                  ),
                  Spacer(),
                  Container(
                    width: 35,
                    height: 35,

                    decoration: BoxDecoration(
                      color: Color(0xFFFBFBFD),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.shade200, width: 1),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Transform.scale(
                        scale: 0.8,
                        child: Icon(Icons.close),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Text(
                'Add an address for your delivery',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                  color: Color(0xFF9E9E9E),
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                child: TextField(
                  controller: controllerEmail,
                  keyboardType: TextInputType.streetAddress,

                  decoration: InputDecoration(
                    hintText: 'Search for your address',
                    hintStyle: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 12,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF113322),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Save Address",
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
