import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages3/payment_page.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  String selectedSkinType = '';
  bool isMonthly = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image(image: AssetImage('images/Group 150.png')),

                Positioned(
                  top: 42,
                  right: 20,
                  child: Container(
                    width: 35,
                    height: 35,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Transform.scale(
                        scale: 0.8,
                        child: Icon(Icons.close, color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 60),
            Center(
              child: Text(
                'Get your best looking self.',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                  color: Color(0xFF113322),
                ),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                'Look better than snapchat fliters',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                  color: Color(0xFF9E9E9E),
                ),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F7F7),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Row(
                        children: [
                          // MONTHLY
                          Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => setState(() => isMonthly = true),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                decoration: BoxDecoration(
                                  color: isMonthly
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Center(
                                  child: Text(
                                    'Monthly',
                                    style: GoogleFonts.inclusiveSans(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      height: 1.2,
                                      color: const Color(0xFF113322),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // ANNUAL
                          Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => setState(() => isMonthly = false),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                decoration: BoxDecoration(
                                  color: !isMonthly
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Annual',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            height: 1.2,
                                            color: const Color(0xFF113322),
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Container(
                                          width: 65,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: const Color(0x11332221),
                                              width: 1,
                                            ),
                                            color: const Color(0x11332221),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              '2 months on us',
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                fontWeight: FontWeight.bold,
                                                height: 1.2,
                                                color: const Color(0xFF113322),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(seconds: 10),
                          curve: Curves.easeOut,
                          width: 220,
                          height: 330,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              width: selectedSkinType == 'Free' ? 1.0 : 1.0,
                              color: selectedSkinType == 'Free'
                                  ? Colors.black
                                  : Colors.grey.shade200,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedSkinType = selectedSkinType == 'Free'
                                    ? ''
                                    : 'Free';
                              });
                            },
                            child: Container(
                              color: Colors.transparent,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Text(
                                          'Free',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Color(0xFF113322),
                                          ),
                                        ),
                                        Spacer(),
                                        Container(
                                          width: 65,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: const Color(0x11332221),
                                              width: 1,
                                            ),
                                            color: const Color(0x11332221),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'popular',
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                fontWeight: FontWeight.bold,
                                                height: 1.2,
                                                color: const Color(0xFF113322),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      'Your skin care journey starts here',
                                      style: GoogleFonts.inclusiveSans(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w700,
                                        height: 1.2,
                                        color: Color(0xFF9E9E9E),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Text(
                                          '₦ 0.00',
                                          style: GoogleFonts.inter(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 5,
                                          ),
                                          child: Text(
                                            '/ month',
                                            style: GoogleFonts.inter(
                                              fontSize: 6,
                                              fontWeight: FontWeight.bold,
                                              height: 1.2,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 15),
                                    Row(
                                      children: [
                                        Image(
                                          image: AssetImage(
                                            'images/Group star.png',
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Get a Two Time Face Scan',
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Image(
                                          image: AssetImage(
                                            'images/Group star.png',
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Get a Personalized Skincare Routine',
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Image(
                                          image: AssetImage(
                                            'images/Group star.png',
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Track your Progress,weeky',
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Image(
                                          image: AssetImage(
                                            'images/Group star.png',
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Routine Budget settings',
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        AnimatedContainer(
                          duration: const Duration(seconds: 10),
                          curve: Curves.easeOut,
                          width: 220,
                          height: 330,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              width: selectedSkinType == 'Premium' ? 1.0 : 1.0,
                              color: selectedSkinType == 'Premium'
                                  ? Colors.black
                                  : Colors.grey.shade200,
                            ),
                            borderRadius: BorderRadius.circular(20),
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
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Text(
                                          'Premium',
                                          style: GoogleFonts.inclusiveSans(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Color(0xFF113322),
                                          ),
                                        ),
                                        Spacer(),
                                        Container(
                                          width: 65,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: const Color(0x11332221),
                                              width: 1,
                                            ),
                                            color: const Color(0x11332221),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Best Value',
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                fontWeight: FontWeight.bold,
                                                height: 1.2,
                                                color: const Color(0xFF113322),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 3),
                                    Text(
                                      'Your skin Routine',
                                      style: GoogleFonts.inclusiveSans(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w700,
                                        height: 1.2,
                                        color: Color(0xFF9E9E9E),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Text(
                                          '₦ 156,000',
                                          style: GoogleFonts.inter(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 5,
                                          ),
                                          child: Text(
                                            '/ year',
                                            style: GoogleFonts.inter(
                                              fontSize: 6,
                                              fontWeight: FontWeight.bold,
                                              height: 1.2,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 15),
                                    Row(
                                      children: [
                                        Image(
                                          image: AssetImage(
                                            'images/Group star.png',
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Everything in Free,Plus:',
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Image(
                                          image: AssetImage(
                                            'images/Group star.png',
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          '20% off your skin care essentials',
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            fontWeight: FontWeight.bold,
                                            height: 1.2,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Image(
                                          image: AssetImage(
                                            'images/Group star.png',
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Skin appearance reports to share',
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                fontWeight: FontWeight.bold,
                                                height: 1.2,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            Text(
                                              'with your dermatologist.',
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                fontWeight: FontWeight.bold,
                                                height: 1.2,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Image(
                                          image: AssetImage(
                                            'images/Group star.png',
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '24/7 Aesthetician Chat.Ask',
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                fontWeight: FontWeight.bold,
                                                height: 1.2,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            Text(
                                              'Anything',
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                fontWeight: FontWeight.bold,
                                                height: 1.2,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return PaymentPage();
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF113322),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Make Subscribtion",
                    style: GoogleFonts.inclusiveSans(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            Container(width: double.infinity, height: 40, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
