import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages3/card_page.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String selectedBankType = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Payment',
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
              SizedBox(height: 15),
              Container(
                width: double.infinity,
                height: 65,

                decoration: BoxDecoration(
                  color: const Color(0xFFF6F6F6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),
                      Text(
                        'Subscription Amount',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          color: const Color(0xA1333333),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        '\$ 11.00',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Payment method',
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              AnimatedContainer(
                duration: const Duration(seconds: 10),
                curve: Curves.easeOut,
                width: double.infinity,
                height: 65,
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F6F6),
                  border: Border.all(
                    width: selectedBankType == 'Mastercard' ? 1.5 : 1.0,
                    color: selectedBankType == 'Mastercard'
                        ? Colors.grey.shade600
                        : Color(0xFFF6F6F6),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedBankType = selectedBankType == 'Mastercard'
                          ? ''
                          : 'Mastercard';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 5),
                        Image(
                          image: AssetImage(
                            'images/Mastercard Logo-Photoroom.png',
                          ),
                          height: 50,
                          width: 50,
                        ),
                        const SizedBox(width: 10),

                        Column(
                          children: [
                            SizedBox(height: 15),
                            Text(
                              'Credit/Debit Card',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                height: 1.2,
                                color: const Color(0xA1333333),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Visa,Mastercard,Verve',
                              style: GoogleFonts.inter(
                                fontSize: 7,
                                fontWeight: FontWeight.w500,
                                height: 1.2,
                                color: const Color(0xA1333333),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          width: 15,
                          height: 15,
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selectedBankType == 'Mastercard'
                                  ? Colors.white
                                  : Colors.grey,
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
                width: double.infinity,
                height: 65,
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F6F6),
                  border: Border.all(
                    width: selectedBankType == 'Palpay' ? 1.5 : 1.0,
                    color: selectedBankType == 'Palpay'
                        ? Colors.grey.shade600
                        : Color(0xFFF6F6F6),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedBankType = selectedBankType == 'Palpay'
                          ? ''
                          : 'Palpay';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 25),
                        Image(
                          image: AssetImage('images/logos_paypal.png'),
                          height: 20,
                          width: 20,
                        ),
                        const SizedBox(width: 30),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 15),
                            Text(
                              'Paypal',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                height: 1.2,
                                color: const Color(0xA1333333),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Pay with Paypal account',
                              style: GoogleFonts.inter(
                                fontSize: 7,
                                fontWeight: FontWeight.w500,
                                height: 1.2,
                                color: const Color(0xA1333333),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          width: 15,
                          height: 15,
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selectedBankType == 'Palpay'
                                  ? Colors.white
                                  : Colors.grey,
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
                width: double.infinity,
                height: 65,
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F6F6),
                  border: Border.all(
                    width: selectedBankType == 'Online payment' ? 1.5 : 1.0,
                    color: selectedBankType == 'Online payment'
                        ? Colors.grey.shade600
                        : Color(0xFFF6F6F6),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedBankType = selectedBankType == 'Online payment'
                          ? ''
                          : 'Online payment';
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(width: 25),
                        Image(
                          image: AssetImage('images/Group (6).png'),
                          height: 20,
                          width: 20,
                        ),
                        const SizedBox(width: 30),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 15),
                            Text(
                              'Online payment',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                height: 1.2,
                                color: const Color(0xA1333333),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Pay with Transfer',
                              style: GoogleFonts.inter(
                                fontSize: 7,
                                fontWeight: FontWeight.w500,
                                height: 1.2,
                                color: const Color(0xA1333333),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          width: 15,
                          height: 15,
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selectedBankType == 'Online payment'
                                  ? Colors.white
                                  : Colors.grey,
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
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return CardPage();
                      },
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 60,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 0.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '+  ',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          height: 1.2,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        'Add Card',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          height: 1.2,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 80),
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
                    "Pay Now",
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
