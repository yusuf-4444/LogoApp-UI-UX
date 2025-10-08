import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:project1_ui_ux/presentation/login/presentation/views/widget/custom_text_button.dart';
import 'package:project1_ui_ux/presentation/login/presentation/views/widget/custom_text_field.dart';
import 'package:project1_ui_ux/presentation/sign%20up/presentation/views/sign_up.dart';
import 'package:project1_ui_ux/presentation/splash/presentation/views/widgets/custom_text_logo.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 150),
                CustomTextLogo(),
                SizedBox(height: 15),
                Text(
                  "Welcome back!",
                  style: TextStyle(
                    fontFamily: GoogleFonts.roboto.toString(),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Log in to existing LOGO account!",
                  style: TextStyle(
                    fontFamily: GoogleFonts.roboto.toString(),
                    fontSize: 12,
                    color: Color(0xff515151),
                  ),
                ),
                SizedBox(height: 30),

                CustomTextField(
                  hint: "Username",
                  icon: Icons.person_outline_outlined,
                ),
                SizedBox(height: 10),

                CustomTextField(hint: "Password", icon: Icons.lock_outline),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 30, top: 10),
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontFamily: GoogleFonts.roboto.toString(),
                          fontWeight: FontWeight.w600,
                          color: Color(0xff515151),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 30),
                CustomTextButton(text: "LOG IN"),

                SizedBox(height: 10),

                Text(
                  "Or sign in using",
                  style: TextStyle(
                    fontFamily: GoogleFonts.roboto.toString(),
                    fontWeight: FontWeight.w400,
                    color: Color(0xff282828),
                  ),
                ),

                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Ionicons.logo_facebook,
                      size: 40,
                      color: Color(0xff1877F2),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Icon(
                        Ionicons.logo_google,
                        size: 40,
                        color: Colors.red,
                      ),
                    ),
                    Icon(Ionicons.logo_apple, size: 40),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don’t have an account?",
                      style: TextStyle(
                        fontFamily: GoogleFonts.roboto.toString(),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return SignUp();
                            },
                          ),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          fontFamily: GoogleFonts.roboto.toString(),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 5,
          child: SvgPicture.asset("assets/images/Rectangle 12.svg"),
        ),
        Positioned(
          right: 120,
          child: SvgPicture.asset("assets/images/Rectangle 11.svg"),
        ),
      ],
    );
  }
}
