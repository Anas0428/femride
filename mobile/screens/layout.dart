import 'package:femride/mobile/screens/landind_screen.dart';
import 'package:femride/web/web_login.dart';
import 'package:flutter/material.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: ((context, constraints) {
      if (constraints.minWidth > 600) {
        return const WebLoginScreen();
      } else {
        return LandingScreen();
      }
    }));
  }
}
