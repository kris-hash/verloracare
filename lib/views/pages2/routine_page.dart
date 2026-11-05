import 'package:flutter/material.dart';
import 'package:verlora_care/views/pages2/routine2_page.dart';

class RoutinePage extends StatefulWidget {
  const RoutinePage({super.key});

  @override
  State<RoutinePage> createState() => _HomePageState();
}

class _HomePageState extends State<RoutinePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Routine2Page());
  }
}
