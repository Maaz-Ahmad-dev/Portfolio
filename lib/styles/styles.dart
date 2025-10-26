import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';

BoxDecoration headerDecor = BoxDecoration(
    gradient:
        LinearGradient(colors: [Colors.transparent, CustomColor.bgLight1]),
    borderRadius: BorderRadius.circular(100));

OutlineInputBorder get getInputBorder {
  return OutlineInputBorder(
    borderSide: BorderSide.none,
    borderRadius: BorderRadius.circular(10),
  );
}
