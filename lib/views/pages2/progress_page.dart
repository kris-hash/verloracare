import 'package:flutter/material.dart';
import 'package:verlora_care/views/pages2/progess2_page.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Progess2Page());
  }
}
