import 'package:flutter/material.dart';
import 'package:verlora_care/views/pages2/analysis3_page.dart';

class AnalysisPage extends StatefulWidget {
  const AnalysisPage({super.key});

  @override
  State<AnalysisPage> createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<AnalysisPage> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Analysis3Page());
  }
}
