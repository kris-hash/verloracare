import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/app/mobile/auth_services.dart';
import 'package:verlora_care/views/pages/forgottenpass_page.dart';
import 'package:verlora_care/views/pages3/profile_image.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController controllerEmail = TextEditingController();
  TextEditingController controllerPassword = TextEditingController();
  String errorMessage = '';

  @override
  void dispose() {
    controllerEmail.dispose();
    controllerPassword.dispose();
    super.dispose();
  }

  void signIN() async {
    final email = controllerEmail.text.trim();
    final password = controllerPassword.text;
    await authService.value.signOut();
    profileImage.value = null;

    if (email.isEmpty || password.isEmpty) {
      setState(() => errorMessage = 'Please fill in all fields');
      return;
    }
    try {
      setState(() => errorMessage = '');
      await authService.value.signIN(
        email: controllerEmail.text.trim(),
        password: controllerPassword.text,
      );
      if (!mounted) return;
      Navigator.popUntil(context, (route) => route.isFirst);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = e.message ?? 'this is not working';
      });
    }
  }

  bool isObscured = true;
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    const Duration globalAnimationDuration = Duration(seconds: 10);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 120),
              Center(
                child: Column(
                  children: [
                    Text(
                      'Welcome back!',
                      style: GoogleFonts.inter(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF113322),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "We're here to help you stay healthy.",
                      style: GoogleFonts.inclusiveSans(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF113322),
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Center(
                child: AnimatedContainer(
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
                      controller: controllerEmail,
                      keyboardType: TextInputType.emailAddress,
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
                          'Enter your Email Address',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        floatingLabelStyle: GoogleFonts.inter(
                          color: Colors.grey.shade600,
                          fontSize: 12,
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
              ),
              SizedBox(height: 20),
              Center(
                child: AnimatedContainer(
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
                      controller: controllerPassword,
                      obscureText: isObscured,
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
                          'Enter your password',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        floatingLabelStyle: GoogleFonts.inter(
                          color: Colors.grey.shade600,
                          fontSize: 12,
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
                        suffixIcon: IconButton(
                          icon: Icon(
                            isObscured
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey.shade600,
                            size: 22,
                          ),
                          onPressed: () {
                            setState(() {
                              isObscured = !isObscured;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: signIN,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF113322),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Login",
                    style: GoogleFonts.inclusiveSans(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              if (errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    errorMessage,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              Center(
                child: TextButton(
                  onPressed: () {
                    final email = controllerEmail.text.trim();
                    if (email.isEmpty) {
                      setState(() => errorMessage = 'Enter your email first');
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ForgottenpassPage(email: email),
                      ),
                    );
                  },
                  child: Text(
                    'Forgot password?',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF113322),
                      height: 1.2,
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
