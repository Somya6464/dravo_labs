import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/utils/custom_colors.dart';

class ButtonPrimaryOutline extends StatelessWidget {
  const ButtonPrimaryOutline({super.key, required this.buttonTitle});

  final String buttonTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
            border: Border.all(color: primaryColor, width: 1)),
        height: 50.h,
        width: double.maxFinite,
        alignment: Alignment.center,
        child: Text(buttonTitle,
            style: TextStyle(
                color: primaryColor,
                fontSize: 16,
                fontWeight: FontWeight.bold)));
  }
}
