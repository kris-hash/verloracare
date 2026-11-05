import 'package:flutter/material.dart';
import 'package:verlora_care/data/notifier.dart';
import 'package:verlora_care/views/pages2/analysis_page.dart';
import 'package:verlora_care/views/pages2/home_page.dart';
import 'package:verlora_care/views/pages2/profile_page.dart';
import 'package:verlora_care/views/pages2/progress_page.dart';
import 'package:verlora_care/views/pages2/routine_page.dart';
import 'package:verlora_care/views/widgets/navbar_widget.dart';

List<Widget> pages = [
  HomePage(),
  AnalysisPage(),
  RoutinePage(),
  ProgressPage(),
  ProfilePage(),
];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedpage, child) {
        return Scaffold(
          body: pages.elementAt(selectedpage),
          bottomNavigationBar: NavbarWidget(),
        );
      },
    );
  }
}
