import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/app/mobile/auth_services.dart';

class UpdateusernamePage extends StatefulWidget {
  const UpdateusernamePage({super.key});

  @override
  State<UpdateusernamePage> createState() => _UpdateusernamePageState();
}

class _UpdateusernamePageState extends State<UpdateusernamePage> {
  TextEditingController controllerName = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String errorMessage = '';

  @override
  void dispose() {
    controllerName.dispose();
    super.dispose();
  }

  void updateUsername() async {
    try {
      await authService.value.updateUsername(username: controllerName.text);
      showSnackBarSucesss();
    } catch (e) {
      showSnackBarfailure();
    }
  }

  void showSnackBarSucesss() {
    ScaffoldMessenger.of(context).clearMaterialBanners();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF113322),
        content: Text(
          'UserNameSucessfullyUpdated',
          style: TextStyle(color: Colors.white),
        ),
        showCloseIcon: true,
      ),
    );
  }

  void showSnackBarfailure() {
    ScaffoldMessenger.of(context).clearMaterialBanners();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF113322),
        content: Text(
          'UserNameNotSucessfullyUpdated',
          style: TextStyle(color: Colors.white),
        ),
        showCloseIcon: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFE7FBE8),
        leading: Transform.scale(
          scale: 0.8,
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
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Profile name',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                  color: const Color(0xFF113322),
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                child: TextField(
                  controller: controllerName,
                  keyboardType: TextInputType.name,

                  decoration: InputDecoration(
                    hintText: 'Enter new Name',
                    hintStyle: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 12,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(width: 1, color: Colors.white),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(width: 1, color: Colors.white),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),
              Text(
                '10/20',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: const Color(0xFF113322),
                ),
              ),
              SizedBox(height: 20),

              Text(
                'You can only change your profile name ones',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: const Color(0xFF113322),
                ),
              ),
              Text(
                'every 7 days.',
                style: GoogleFonts.inclusiveSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: const Color(0xFF113322),
                ),
              ),
              SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: updateUsername,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF113322),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Save",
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
