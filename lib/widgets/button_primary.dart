import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';

class ButtonPrimary extends StatelessWidget {
  const ButtonPrimary({super.key, required this.buttonTitle, this.buttonColor , this.buttonTextColor});

  final String buttonTitle;
  final Color? buttonColor;
  final Color? buttonTextColor;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.sp),
        color: buttonColor ?? primaryColor,
      ),
      height: 50.h,
      width: double.maxFinite,
      alignment: Alignment.center,
      child: Text(
        buttonTitle,
            style:  TextStyle(
                color: buttonTextColor ?? Colors.white,
                fontSize: dimen18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
