import 'package:flutter/material.dart';
import 'package:project1_ui_ux/presentation/splash/presentation/views/splash_view.dart';

void main() {
  runApp(Project1UiUX());
}

class Project1UiUX extends StatelessWidget {
  const Project1UiUX({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashView(),
      theme: ThemeData(fontFamily: "Prime"),
    );
  }
}
