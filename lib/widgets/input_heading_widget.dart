import 'package:flutter/cupertino.dart';

import '../utils/custom_colors.dart';

class InputHeadingWidget extends StatelessWidget {
  const InputHeadingWidget({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w400,
          fontSize: 13),
    );
  }
}
