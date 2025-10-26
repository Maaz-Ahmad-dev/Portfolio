import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      width: double.maxFinite,
      alignment: Alignment.center,
      child: Text(
        "Made by Maaz Ahmad with Flutter 𝐅",
        style: TextStyle(
            color: CustomColor.whiteSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w400),
      ),
    );
  }
}
