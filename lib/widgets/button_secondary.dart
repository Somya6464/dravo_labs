import 'package:flutter/material.dart';
import 'package:gradko_app/utils/extensions.dart';

import '../utils/custom_colors.dart';

class ButtonSecondary extends StatelessWidget {
  const ButtonSecondary({super.key, this.buttonTitle, this.buttonIcon, this.buttonColor, this.textColor});

  final String? buttonTitle;
  final String? buttonIcon;
  final Color? buttonColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: buttonColor ?? secondaryColor),
        height: 50,
        width: double.maxFinite,
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(buttonIcon ?? "assets/images/add_circle_icon.png"),
            spacing(width: 7),
            Text(buttonTitle ?? "",
                style:  TextStyle(
                    color: textColor ?? Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600))
          ],
        ));
  }
}
