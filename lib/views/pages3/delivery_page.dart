import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages3/setdelivery_page.dart';

class DeliveryPage extends StatefulWidget {
  const DeliveryPage({super.key});

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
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

              Center(
                child: Image(
                  image: AssetImage(
                    'images/Green Scooter Delivery Navigator (1) 1.png',
                  ),
                ),
              ),
              SizedBox(height: 25),
              Center(
                child: Text(
                  'No delivery address',
                  style: GoogleFonts.inclusiveSans(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    color: Color(0xFF113322),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  'Add an address to get started with',
                  style: GoogleFonts.inclusiveSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ),
              Center(
                child: Text(
                  'your order',
                  style: GoogleFonts.inclusiveSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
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
                          return SetdeliveryPage();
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
                    "set Delivery Address",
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
