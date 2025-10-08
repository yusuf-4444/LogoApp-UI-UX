import 'package:flutter/material.dart';

class CustomTextLogo extends StatelessWidget {
  const CustomTextLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (Rect bounds) {
          return LinearGradient(
            colors: [Color(0xff91DDFF), Color(0xff7A9EAE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ).createShader(bounds);
        },
        child: Text("LOGO", style: TextStyle(fontSize: 50)),
      ),
    );
  }
}
