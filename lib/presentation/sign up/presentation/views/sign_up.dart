import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project1_ui_ux/presentation/login/presentation/views/login_view.dart';
import 'package:project1_ui_ux/presentation/login/presentation/views/widget/custom_text_button.dart';
import 'package:project1_ui_ux/presentation/login/presentation/views/widget/custom_text_field.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,

          children: [
            SizedBox(height: 80),
            Text(
              "Let’s Get Started!",
              style: TextStyle(
                fontFamily: GoogleFonts.roboto.toString(),
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Create an account on MNZL to get all features",
              style: TextStyle(
                fontFamily: GoogleFonts.roboto.toString(),
                fontSize: 12,
                color: Color(0xff515151),
              ),
            ),

            SizedBox(height: 15),

            CustomTextField(
              hint: "First Name",
              icon: Icons.person_outline_outlined,
            ),
            SizedBox(height: 15),

            CustomTextField(
              hint: "Last Name",
              icon: Icons.person_outline_outlined,
            ),
            SizedBox(height: 15),

            CustomTextField(
              hint: "User Name",
              icon: Icons.person_outline_outlined,
            ),
            SizedBox(height: 15),

            CustomTextField(hint: "Email", icon: Icons.email_outlined),
            SizedBox(height: 15),

            CustomTextField(hint: "Password", icon: Icons.lock_outline),
            SizedBox(height: 15),

            CustomTextField(hint: "Confirm Password", icon: Icons.lock_outline),

            SizedBox(height: 20),

            CustomTextButton(text: "CREATE"),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(fontFamily: GoogleFonts.roboto.toString()),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return LoginView();
                        },
                      ),
                    );
                  },
                  child: Text(
                    "Login here",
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
    );
  }
}
