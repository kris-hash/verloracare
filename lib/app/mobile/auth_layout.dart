import 'package:flutter/material.dart';
import 'package:verlora_care/app/mobile/auth_services.dart';
import 'package:verlora_care/views/pages/getstarted1_page.dart';
import 'package:verlora_care/views/pages3/apploading_page.dart';
import 'package:verlora_care/views/widget_tree.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, this.pageIfNotConnected});

  final Widget? pageIfNotConnected;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: authService,
      builder: (context, authService, child) {
        return StreamBuilder(
          stream: authService.authStateChanges,
          builder: (context, snapshot) {
            Widget widget;
            if (snapshot.connectionState == ConnectionState.waiting) {
              widget = ApploadingPage();
            } else if (snapshot.hasData) {
              widget = const WidgetTree();
            } else {
              widget = pageIfNotConnected ?? const Getstarted1Page();
            }
            return widget;
          },
        );
      },
    );
  }
}
