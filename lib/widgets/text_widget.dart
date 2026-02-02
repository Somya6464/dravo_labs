import 'package:flutter/material.dart';

import '../utils/custom_colors.dart';
import '../utils/font_family.dart';

class TextWidget extends StatelessWidget {
  const TextWidget(
      {super.key,
      required this.text,
      this.textSize,
      this.fontWeight,
      this.fontColor, this.textAlign});

  final String text;
  final double? textSize;
  final FontWeight? fontWeight;
  final Color? fontColor;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
          color: fontColor ?? textColor,
          fontFamily: FontFamily.openSans,
          fontWeight: fontWeight ?? FontWeight.w500,
          fontSize: textSize ?? 14),
    );
  }
}
