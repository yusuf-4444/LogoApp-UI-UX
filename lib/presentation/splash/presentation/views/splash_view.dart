import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project1_ui_ux/presentation/login/presentation/views/login_view.dart';
import 'package:project1_ui_ux/presentation/splash/presentation/views/widgets/custom_text_logo.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return LoginView();
          },
        ),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 70),
              CustomTextLogo(),
              SizedBox(height: 100),
              Center(
                child: Image.asset(
                  "assets/images/730_generated-removebg-preview.png",
                  height: 330,
                  width: 400,
                ),
              ),
              Text(
                "LOREM IPSUM",
                style: TextStyle(
                  fontFamily: GoogleFonts.inter.toString(),
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
              Text(
                "Lorem Ipsum is a dummy text used as placeholder",
                maxLines: 2,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: GoogleFonts.inter.toString(),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 65,
          bottom: 400,
          child: SvgPicture.asset("assets/images/Vector (1).svg"),
        ),
        Positioned(
          left: 120,
          bottom: 450,
          child: SvgPicture.asset("assets/images/Vector (1).svg"),
        ),

        Positioned(
          left: 38,
          bottom: 370,
          child: SvgPicture.asset("assets/images/Group.svg"),
        ),

        Positioned(
          left: 93,
          bottom: 420,
          child: SvgPicture.asset("assets/images/Group.svg"),
        ),
      ],
    );
  }
}
