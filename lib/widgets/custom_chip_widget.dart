import 'package:flutter/material.dart';
import 'package:gradko_app/utils/custom_colors.dart';
import 'package:gradko_app/utils/dimens.dart';

class CustomChipWidget extends StatefulWidget {
  const CustomChipWidget({super.key, required this.chipText});

  final String chipText;

  @override
  State<CustomChipWidget> createState() => _CustomChipWidgetState();
}

class _CustomChipWidgetState extends State<CustomChipWidget> {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: dimen16,vertical: dimen10),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(24.0),

      ),
      child: Text(
        textAlign: TextAlign.center,
        widget.chipText,
        style: const TextStyle(
          color:  Colors.white,
          fontSize: dimen13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
