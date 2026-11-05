import 'package:image_picker/image_picker.dart';

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PickimagePage extends StatefulWidget {
  const PickimagePage({super.key});

  @override
  State<PickimagePage> createState() => _PickimagePageState();
}

class _PickimagePageState extends State<PickimagePage> {
  File? _selectedImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          'Pick An Image from Gallery',
          style: GoogleFonts.inclusiveSans(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            height: 1.2,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.60,
        width: MediaQuery.sizeOf(context).width * 1,
        child: _selectedImage == null
            ? Center(child: Text('Please select an image'))
            : Image.file(_selectedImage!),
      ),
      floatingActionButton: Row(
        children: [
          SizedBox(width: 30),
          if (_selectedImage != null) ...[
            FloatingActionButton(
              heroTag: 'confirmbtn',
              onPressed: () {},
              child: Icon(Icons.check_circle),
            ),
          ],
          Spacer(),
          FloatingActionButton(
            heroTag: 'Pickerbtn',
            onPressed: () {
              _pickImageFromGallery();
            },
            child: Icon(Icons.camera_alt),
          ),
        ],
      ),
    );
  }

  Future _pickImageFromGallery() async {
    final returnedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (returnedImage == null) return;
    setState(() {
      _selectedImage = File(returnedImage.path);
    });
  }
}
