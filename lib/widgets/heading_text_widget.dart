import 'package:flutter/material.dart';
import 'package:gradko_app/utils/font_family.dart';

import '../utils/custom_colors.dart';

class HeadingTextWidget extends StatelessWidget {
  const HeadingTextWidget(
      {super.key,
      required this.text,
      this.textSize,
      this.fontWeight = FontWeight.bold,
      this.textColor});

  final String text;
  final double? textSize;
  final FontWeight? fontWeight;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          color: textColor ?? headingColor,
          fontFamily: FontFamily.openSans,
          fontWeight: FontWeight.bold,
          fontSize: textSize ?? 22),
    );
  }
}
